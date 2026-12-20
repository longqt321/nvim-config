#!/usr/bin/env python3
import http.server
import pathlib
import subprocess
import sys
import tempfile

source = pathlib.Path(sys.argv[1]).resolve()
port = int(sys.argv[2])
css = pathlib.Path(sys.argv[3]) if len(sys.argv) > 3 else None

SCRIPT = """<script>
(function () {
  const key = "preview-scroll:" + location.pathname;
  const saved = sessionStorage.getItem(key);
  if (saved) { window.scrollTo(0, parseInt(saved, 10)); sessionStorage.removeItem(key); }
  let current = null;
  setInterval(async () => {
    try {
      const res = await fetch("/mtime", { cache: "no-store" });
      const value = await res.text();
      if (current === null) current = value;
      else if (value !== current) {
        sessionStorage.setItem(key, String(window.scrollY));
        location.reload();
      }
    } catch (err) {}
  }, 1000);
})();
</script>"""


def render():
    if source.suffix.lower() == ".ipynb":
        with tempfile.TemporaryDirectory() as tmp:
            out = pathlib.Path(tmp) / "notebook.html"
            subprocess.run(
                ["jupyter", "nbconvert", "--to", "html", "--output", str(out), str(source)],
                check=True,
                capture_output=True,
            )
            return out.read_text(encoding="utf-8")
    cmd = ["pandoc", str(source), "--standalone", "--math-method=mathjax"]
    if css and css.exists():
        cmd += ["--css", str(css), "--embed-resources"]
    res = subprocess.run(cmd, check=True, capture_output=True)
    return res.stdout.decode("utf-8", "replace")


class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/mtime":
            body = str(source.stat().st_mtime_ns).encode()
            self.send_response(200)
            self.send_header("Content-Type", "text/plain")
            self.send_header("Cache-Control", "no-store")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
            return
        try:
            html = render()
        except Exception as err:
            html = f"<pre>{err}</pre>"
        if "</body>" in html:
            html = html.replace("</body>", SCRIPT + "</body>", 1)
        else:
            html += SCRIPT
        body = html.encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):
        pass


with http.server.ThreadingHTTPServer(("127.0.0.1", port), Handler) as server:
    server.serve_forever()
