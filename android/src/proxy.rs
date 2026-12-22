//! Local HTTP server on 127.0.0.1 for HLS playlists/segments and subtitles.
//! The Android MediaPlayer plays from this local server.

use std::collections::HashMap;
use std::io::{BufRead, BufReader, Read, Write};
use std::net::{TcpListener, TcpStream};
use std::sync::atomic::{AtomicU16, Ordering};
use std::sync::OnceLock;
use std::time::Duration;

use base64::Engine;

use crate::api::{self, srt_to_vtt, subtitle_srt};
use crate::http;

static PORT: AtomicU16 = AtomicU16::new(0);
static WS_KEY: OnceLock<String> = OnceLock::new();

pub fn start() -> u16 {
    let key = WS_KEY.get_or_init(api::derive_ws_key).clone();
    let _ = key;
    let listener = match TcpListener::bind("127.0.0.1:0") {
        Ok(l) => l,
        Err(e) => {
            log::error!("proxy bind failed: {e}");
            return 0;
        }
    };
    let port = listener.local_addr().map(|a| a.port()).unwrap_or(0);
    PORT.store(port, Ordering::SeqCst);
    std::thread::Builder::new()
        .name("proxy".into())
        .spawn(move || {
            for conn in listener.incoming() {
                match conn {
                    Ok(stream) => {
                        std::thread::spawn(move || {
                            let _ = handle_connection(stream);
                        });
                    }
                    Err(_) => continue,
                }
            }
        })
        .ok();
    port
}

fn key() -> &'static str {
    WS_KEY.get_or_init(api::derive_ws_key)
}

fn token_for(upstream: &str) -> String {
    let raw = base64::engine::general_purpose::URL_SAFE_NO_PAD.encode(upstream.as_bytes());
    let sig = api::hmac_hex(key(), &raw);
    format!("{raw}.{}", &sig[..16])
}

fn decode_token(token: &str) -> Option<String> {
    let (raw, sig) = token.rsplit_once('.')?;
    let expected = api::hmac_hex(key(), raw);
    if sig != &expected[..16] {
        return None;
    }
    let bytes = base64::engine::general_purpose::URL_SAFE_NO_PAD
        .decode(raw.as_bytes())
        .ok()?;
    let url = String::from_utf8(bytes).ok()?;
    if url.starts_with("http://") || url.starts_with("https://") {
        Some(url)
    } else {
        None
    }
}

pub fn playlist_url(upstream: &str) -> String {
    let port = PORT.load(Ordering::SeqCst);
    let token = token_for(upstream);
    format!("http://127.0.0.1:{port}/stream/{token}/playlist.m3u8")
}

pub fn subtitle_url(vod_id: &str, episode: u32) -> Option<String> {
    if !api::has_subtitle(vod_id, episode) {
        return None;
    }
    let port = PORT.load(Ordering::SeqCst);
    Some(format!("http://127.0.0.1:{port}/subtitle/{vod_id}/{episode}.vtt"))
}

fn reason(status: u16) -> &'static str {
    match status {
        200 => "OK",
        206 => "Partial Content",
        403 => "Forbidden",
        404 => "Not Found",
        502 => "Bad Gateway",
        _ => "Error",
    }
}

fn respond(
    stream: &mut TcpStream,
    status: u16,
    content_type: &str,
    extra: &[(&str, String)],
    body: &[u8],
) -> std::io::Result<()> {
    let mut head = format!(
        "HTTP/1.1 {status} {}\r\nContent-Type: {content_type}\r\nContent-Length: {}\r\nConnection: close\r\n",
        reason(status),
        body.len()
    );
    for (k, v) in extra {
        head.push_str(&format!("{k}: {v}\r\n"));
    }
    head.push_str("\r\n");
    stream.write_all(head.as_bytes())?;
    stream.write_all(body)?;
    stream.flush()
}

fn handle_connection(mut stream: TcpStream) -> std::io::Result<()> {
    let _ = stream.set_read_timeout(Some(Duration::from_secs(15)));
    let _ = stream.set_write_timeout(Some(Duration::from_secs(30)));
    let mut reader = BufReader::new(stream.try_clone()?);
    let mut first = String::new();
    if reader.read_line(&mut first)? == 0 {
        return Ok(());
    }
    let mut parts = first.split_whitespace();
    let method = parts.next().unwrap_or("").to_string();
    let target = parts.next().unwrap_or("/").to_string();
    let mut headers: HashMap<String, String> = HashMap::new();
    loop {
        let mut line = String::new();
        if reader.read_line(&mut line)? == 0 {
            break;
        }
        let trimmed = line.trim_end_matches(['\r', '\n']);
        if trimmed.is_empty() {
            break;
        }
        if let Some((k, v)) = trimmed.split_once(':') {
            headers.insert(k.trim().to_ascii_lowercase(), v.trim().to_string());
        }
    }
    if method != "GET" && method != "HEAD" {
        return respond(&mut stream, 404, "text/plain", &[], b"not found");
    }

    let path_only = target.split('?').next().unwrap_or(&target).to_string();
    if let Some(rest) = path_only.strip_prefix("/stream/") {
        let (token, tail) = match rest.split_once('/') {
            Some((t, tail)) => (t, tail),
            None => (rest, ""),
        };
        let Some(upstream) = decode_token(token) else {
            return respond(&mut stream, 404, "text/plain", &[], b"bad token");
        };
        let base = upstream
            .split('?')
            .next()
            .unwrap_or(&upstream)
            .rsplit_once('/')
            .map(|(b, _)| b.to_string())
            .unwrap_or_default();
        if tail == "playlist.m3u8" {
            let signed = api::sign_stream_url(&upstream, key());
            match http::request(
                "GET",
                &signed,
                &[("User-Agent", "Mozi")],
                None,
                Duration::from_secs(20),
            ) {
                Ok(resp) if resp.status == 200 => {
                    let text = resp.text();
                    let mut lines = Vec::new();
                    for line in text.lines() {
                        let item = line.trim();
                        if item.is_empty() || item.starts_with('#') {
                            lines.push(line.to_string());
                        } else {
                            let rel = if item.starts_with("http://")
                                || item.starts_with("https://")
                                || item.starts_with('/')
                            {
                                let (p, q) = match item.split_once('?') {
                                    Some((p, q)) => (p, Some(q)),
                                    None => (item, None),
                                };
                                let name = p.rsplit('/').next().unwrap_or(p);
                                match q {
                                    Some(q) => format!("{name}?{q}"),
                                    None => name.to_string(),
                                }
                            } else {
                                item.to_string()
                            };
                            lines.push(format!("seg/{rel}"));
                        }
                    }
                    let body = format!("{}\n", lines.join("\n"));
                    return respond(
                        &mut stream,
                        200,
                        "application/vnd.apple.mpegurl",
                        &[("Cache-Control", "no-store".into())],
                        body.as_bytes(),
                    );
                }
                Ok(resp) => {
                    let msg = format!("playlist upstream HTTP {}", resp.status);
                    return respond(&mut stream, 502, "text/plain", &[], msg.as_bytes());
                }
                Err(e) => {
                    let msg = format!("playlist error: {e}");
                    return respond(&mut stream, 502, "text/plain", &[], msg.as_bytes());
                }
            }
        } else if let Some(rel) = tail.strip_prefix("seg/") {
            let upstream_url = format!("{base}/{rel}");
            let signed = api::sign_stream_url(&upstream_url, key());
            let range = headers.get("range").cloned();
            let mut req_headers: Vec<(&str, &str)> = vec![("User-Agent", "Mozi")];
            if let Some(r) = range.as_deref() {
                req_headers.push(("Range", r));
            }
            match http::request("GET", &signed, &req_headers, None, Duration::from_secs(30)) {
                Ok(resp) if resp.status < 400 => {
                    let mut extra: Vec<(&str, String)> = vec![
                        ("Accept-Ranges", "bytes".into()),
                        ("Cache-Control", "no-store".into()),
                    ];
                    if let Some(v) = resp.header("content-range") {
                        extra.push(("Content-Range", v.to_string()));
                    }
                    return respond(
                        &mut stream,
                        resp.status,
                        "video/mp2t",
                        &extra,
                        &resp.body,
                    );
                }
                Ok(resp) => {
                    let msg = format!("segment upstream HTTP {}", resp.status);
                    return respond(&mut stream, 502, "text/plain", &[], msg.as_bytes());
                }
                Err(e) => {
                    let msg = format!("segment error: {e}");
                    return respond(&mut stream, 502, "text/plain", &[], msg.as_bytes());
                }
            }
        }
    } else if let Some(rest) = path_only.strip_prefix("/subtitle/") {
        if let Some(name) = rest.strip_suffix(".vtt") {
            if let Some((vod, ep)) = name.rsplit_once('/') {
                if let Ok(ep_num) = ep.parse::<u32>() {
                    if let Some(srt) = subtitle_srt(vod, ep_num) {
                        let vtt = srt_to_vtt(srt);
                        return respond(
                            &mut stream,
                            200,
                            "text/vtt; charset=utf-8",
                            &[("Cache-Control", "public, max-age=3600".into())],
                            vtt.as_bytes(),
                        );
                    }
                }
            }
        }
    }
    respond(&mut stream, 404, "text/plain", &[], b"not found")
}

#[allow(dead_code)]
fn _unused(_: &mut dyn Read) {}
