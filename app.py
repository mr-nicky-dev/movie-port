"""Vercel entrypoint: Flask wrapper around the MovieCine web app.

The frontend (``public/``) is served by the Vercel CDN. API and stream routes
are handled by this single Flask function, which reuses the logic in
``native/moviecine.py``.
"""

import io
import sys
from pathlib import Path

from flask import Flask, Response, request

ROOT = Path(__file__).resolve().parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from native.moviecine import WebApp, allowed_cors_origin  # noqa: E402

app = Flask(__name__)
web = WebApp()


class _CaptureHandler:
    """Adapts a Flask request to the BaseHTTPRequestHandler API used by WebApp."""

    def __init__(self, path, headers, method="GET", body=b""):
        self.path = path
        self.command = method
        self.headers = headers
        self.rfile = io.BytesIO(body)
        self.wfile = io.BytesIO()
        self.status = 200
        self._headers = []

    def send_response(self, code, message=None):
        self.status = code

    def send_header(self, name, value):
        self._headers.append((name, str(value)))

    def end_headers(self):
        pass

    def send_error(self, code, message=None, explain=None):
        self.status = code
        self.wfile = io.BytesIO((message or "").encode("utf-8"))
        self._headers = [("Content-Type", "text/plain; charset=utf-8")]


def _full_path():
    query = request.query_string.decode("utf-8", "replace")
    return request.path + ("?" + query if query else "")


def _run(method):
    body = request.get_data() if method == "POST" else b""
    handler = _CaptureHandler(_full_path(), request.headers, method, body)
    try:
        if method == "POST":
            web.handle_post(handler)
        else:
            web.handle_get(handler)
    except Exception:  # keep the same JSON error shape as the local server
        handler.status = 502
        handler._headers = [("Content-Type", "application/json; charset=utf-8")]
        handler.wfile = io.BytesIO(
            b'{"error": "Layanan sedang sibuk. Coba lagi."}'
        )
    skip = {"content-length", "transfer-encoding", "connection"}
    headers = [(k, v) for k, v in handler._headers if k.lower() not in skip]
    return Response(handler.wfile.getvalue(), status=handler.status, headers=headers)


@app.route("/api/<path:subpath>", methods=["GET", "POST"])
def api_route(subpath):
    return _run(request.method)


@app.route("/stream/<path:subpath>", methods=["GET"])
def stream_route(subpath):
    return _run("GET")


@app.route("/favicon.ico")
def favicon():
    return Response(status=204)


@app.after_request
def add_cors(resp):
    if request.path.startswith("/api/"):
        origin = allowed_cors_origin(request.headers)
        if origin:
            resp.headers["Access-Control-Allow-Origin"] = origin
            resp.headers["Vary"] = "Origin"
            resp.headers["Access-Control-Allow-Headers"] = "Content-Type, Authorization"
            resp.headers["Access-Control-Allow-Methods"] = "GET, POST, OPTIONS"
    return resp
