//! Tiny blocking HTTP/1.1 client with rustls (ring) for Android.
//! Keeps memory low by avoiding async runtimes and large HTTP stacks.

use std::io::{BufRead, BufReader, Read, Write};
use std::net::TcpStream;
use std::sync::{Arc, OnceLock};
use std::time::Duration;

use rustls::pki_types::ServerName;
use rustls::{ClientConfig, ClientConnection, RootCertStore, StreamOwned};

pub struct Response {
    pub status: u16,
    pub headers: Vec<(String, String)>,
    pub body: Vec<u8>,
}

impl Response {
    pub fn header(&self, name: &str) -> Option<&str> {
        let lname = name.to_ascii_lowercase();
        self.headers
            .iter()
            .find(|(k, _)| k == &lname)
            .map(|(_, v)| v.as_str())
    }

    pub fn text(&self) -> String {
        String::from_utf8_lossy(&self.body).into_owned()
    }
}

trait ReadWrite: Read + Write {}
impl<T: Read + Write> ReadWrite for T {}

fn tls_config() -> Arc<ClientConfig> {
    static CFG: OnceLock<Arc<ClientConfig>> = OnceLock::new();
    CFG.get_or_init(|| {
        let mut roots = RootCertStore::empty();
        roots.extend(webpki_roots::TLS_SERVER_ROOTS.iter().cloned());
        let cfg = ClientConfig::builder()
            .with_root_certificates(roots)
            .with_no_client_auth();
        Arc::new(cfg)
    })
    .clone()
}

struct Target {
    tls: bool,
    host: String,
    port: u16,
    path: String,
}

fn parse_url(url: &str) -> Result<Target, String> {
    let (scheme, rest) = url
        .split_once("://")
        .ok_or_else(|| format!("bad url: {url}"))?;
    let tls = match scheme {
        "https" => true,
        "http" => false,
        _ => return Err(format!("unsupported scheme: {scheme}")),
    };
    let (authority, path) = match rest.find('/') {
        Some(i) => (&rest[..i], &rest[i..]),
        None => (rest, "/"),
    };
    let authority = authority.rsplit('@').next().unwrap_or(authority);
    let (host, port) = if let Some(i) = authority.rfind(':') {
        if !authority[i + 1..].is_empty() && authority[i + 1..].chars().all(|c| c.is_ascii_digit()) {
            let p: u16 = authority[i + 1..].parse().unwrap_or(if tls { 443 } else { 80 });
            (&authority[..i], p)
        } else {
            (authority, if tls { 443 } else { 80 })
        }
    } else {
        (authority, if tls { 443 } else { 80 })
    };
    if host.is_empty() {
        return Err("empty host".into());
    }
    Ok(Target {
        tls,
        host: host.to_string(),
        port,
        path: path.to_string(),
    })
}

fn connect(target: &Target, timeout: Duration) -> Result<Box<dyn ReadWrite>, String> {
    let addrs: Vec<_> = std::net::ToSocketAddrs::to_socket_addrs(&(target.host.as_str(), target.port))
        .map_err(|e| format!("resolve {}: {e}", target.host))?
        .collect();
    let mut last_err = String::from("no address");
    let mut stream: Option<TcpStream> = None;
    for addr in addrs {
        match TcpStream::connect_timeout(&addr, timeout) {
            Ok(s) => {
                stream = Some(s);
                break;
            }
            Err(e) => last_err = e.to_string(),
        }
    }
    let stream = stream.ok_or_else(|| format!("connect {}: {last_err}", target.host))?;
    let _ = stream.set_read_timeout(Some(timeout));
    let _ = stream.set_write_timeout(Some(timeout));
    let _ = stream.set_nodelay(true);

    if target.tls {
        let name = ServerName::try_from(target.host.clone())
            .map_err(|e| format!("bad server name: {e}"))?;
        let conn = ClientConnection::new(tls_config(), name)
            .map_err(|e| format!("tls init: {e}"))?;
        Ok(Box::new(StreamOwned::new(conn, stream)))
    } else {
        Ok(Box::new(stream))
    }
}

fn write_request(
    stream: &mut dyn ReadWrite,
    method: &str,
    target: &Target,
    headers: &[(&str, &str)],
    body: Option<&[u8]>,
) -> Result<(), String> {
    let mut req = String::new();
    req.push_str(&format!("{method} {} HTTP/1.1\r\n", target.path));
    let host_header = if (target.tls && target.port == 443) || (!target.tls && target.port == 80) {
        target.host.clone()
    } else {
        format!("{}:{}", target.host, target.port)
    };
    req.push_str(&format!("Host: {host_header}\r\n"));
    req.push_str("Connection: close\r\n");
    req.push_str("Accept-Encoding: identity\r\n");
    let mut has_ua = false;
    for (k, v) in headers {
        if k.eq_ignore_ascii_case("user-agent") {
            has_ua = true;
        }
        req.push_str(&format!("{k}: {v}\r\n"));
    }
    if !has_ua {
        req.push_str("User-Agent: Mozi\r\n");
    }
    if let Some(b) = body {
        req.push_str(&format!("Content-Length: {}\r\n", b.len()));
    }
    req.push_str("\r\n");
    stream
        .write_all(req.as_bytes())
        .map_err(|e| format!("write: {e}"))?;
    if let Some(b) = body {
        stream.write_all(b).map_err(|e| format!("write body: {e}"))?;
    }
    stream.flush().map_err(|e| format!("flush: {e}"))?;
    Ok(())
}

fn read_headers(reader: &mut dyn BufRead) -> Result<(u16, Vec<(String, String)>), String> {
    let mut line = String::new();
    let n = reader.read_line(&mut line).map_err(|e| format!("read: {e}"))?;
    if n == 0 {
        return Err("empty response".into());
    }
    let mut parts = line.trim().split_whitespace();
    let _proto = parts.next();
    let status: u16 = parts
        .next()
        .and_then(|s| s.parse().ok())
        .ok_or_else(|| format!("bad status line: {}", line.trim()))?;
    let mut headers = Vec::new();
    loop {
        line.clear();
        let n = reader.read_line(&mut line).map_err(|e| format!("read: {e}"))?;
        if n == 0 || line == "\r\n" || line == "\n" {
            break;
        }
        if let Some((k, v)) = line.split_once(':') {
            headers.push((k.trim().to_ascii_lowercase(), v.trim().to_string()));
        }
    }
    Ok((status, headers))
}

fn find_header<'a>(headers: &'a [(String, String)], name: &str) -> Option<&'a str> {
    headers
        .iter()
        .find(|(k, _)| k == name)
        .map(|(_, v)| v.as_str())
}

fn read_body(reader: &mut dyn BufRead, headers: &[(String, String)]) -> Result<Vec<u8>, String> {
    let chunked = find_header(headers, "transfer-encoding")
        .map(|v| v.to_ascii_lowercase().contains("chunked"))
        .unwrap_or(false);
    if chunked {
        let mut out = Vec::new();
        loop {
            let mut size_line = String::new();
            reader
                .read_line(&mut size_line)
                .map_err(|e| format!("read chunk: {e}"))?;
            let size = usize::from_str_radix(size_line.trim().split(';').next().unwrap_or(""), 16)
                .map_err(|_| format!("bad chunk size: {}", size_line.trim()))?;
            if size == 0 {
                break;
            }
            let mut buf = vec![0u8; size];
            reader
                .read_exact(&mut buf)
                .map_err(|e| format!("read chunk body: {e}"))?;
            out.extend_from_slice(&buf);
            let mut crlf = [0u8; 2];
            let _ = reader.read_exact(&mut crlf);
        }
        return Ok(out);
    }
    if let Some(len) = find_header(headers, "content-length") {
        let len: usize = len.trim().parse().unwrap_or(0);
        let mut out = vec![0u8; len];
        reader
            .read_exact(&mut out)
            .map_err(|e| format!("read body: {e}"))?;
        return Ok(out);
    }
    let mut out = Vec::new();
    reader
        .read_to_end(&mut out)
        .map_err(|e| format!("read body: {e}"))?;
    Ok(out)
}

pub fn request(
    method: &str,
    url: &str,
    headers: &[(&str, &str)],
    body: Option<&[u8]>,
    timeout: Duration,
) -> Result<Response, String> {
    let target = parse_url(url)?;
    let mut stream = connect(&target, timeout)?;
    write_request(&mut *stream, method, &target, headers, body)?;
    let mut reader = BufReader::new(stream);
    let (status, resp_headers) = read_headers(&mut reader)?;
    let body = if method == "HEAD" || status == 204 || status == 304 || (100..200).contains(&status) {
        Vec::new()
    } else {
        read_body(&mut reader, &resp_headers)?
    };
    Ok(Response {
        status,
        headers: resp_headers,
        body,
    })
}

pub fn get(url: &str, headers: &[(&str, &str)]) -> Result<Response, String> {
    request("GET", url, headers, None, Duration::from_secs(30))
}

/// Download a URL into a file. Calls `progress(done_bytes, total_bytes)`.
pub fn download(
    url: &str,
    dest: &std::path::Path,
    headers: &[(&str, &str)],
    progress: &mut dyn FnMut(u64, u64),
) -> Result<u64, String> {
    let target = parse_url(url)?;
    let mut stream = connect(&target, Duration::from_secs(30))?;
    write_request(&mut *stream, "GET", &target, headers, None)?;
    let mut reader = BufReader::new(stream);
    let (status, resp_headers) = read_headers(&mut reader)?;
    if status != 200 {
        return Err(format!("download HTTP {status}"));
    }
    let total: u64 = find_header(&resp_headers, "content-length")
        .and_then(|v| v.trim().parse().ok())
        .unwrap_or(0);
    let mut file = std::fs::File::create(dest).map_err(|e| format!("create file: {e}"))?;
    let mut buf = [0u8; 64 * 1024];
    let mut done: u64 = 0;
    loop {
        let n = reader.read(&mut buf).map_err(|e| format!("read: {e}"))?;
        if n == 0 {
            break;
        }
        file.write_all(&buf[..n]).map_err(|e| format!("write: {e}"))?;
        done += n as u64;
        progress(done, total);
    }
    let _ = file.flush();
    Ok(done)
}

/// Percent-encode a form body (`application/x-www-form-urlencoded`).
pub fn form_encode(pairs: &[(String, String)]) -> String {
    let mut out = String::new();
    for (i, (k, v)) in pairs.iter().enumerate() {
        if i > 0 {
            out.push('&');
        }
        out.push_str(&enc(k));
        out.push('=');
        out.push_str(&enc(v));
    }
    out
}

fn enc(s: &str) -> String {
    let mut out = String::new();
    for b in s.bytes() {
        match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'_' | b'.' | b'~' => out.push(b as char),
            b' ' => out.push('+'),
            _ => out.push_str(&format!("%{:02X}", b)),
        }
    }
    out
}

pub fn url_encode(s: &str) -> String {
    let mut out = String::new();
    for b in s.bytes() {
        match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'_' | b'.' | b'~' => out.push(b as char),
            _ => out.push_str(&format!("%{:02X}", b)),
        }
    }
    out
}
