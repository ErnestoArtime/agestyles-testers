// Única dirección que conocen las apps: reparte entre las pasarelas reales y las fotos locales.
import http from "node:http";
import fs from "node:fs";
import path from "node:path";
const MEDIA = process.env.MEDIA_DIR;
let extra = 0, fallo = 0; // retraso (ms) y códigos de fallo para probar red lenta o caída
http.createServer((q, r) => {
  const url = new URL(q.url, "http://x");
  if (url.pathname === "/_lab") { extra = Number(url.searchParams.get("ms") ?? 0); fallo = Number(url.searchParams.get("fallo") ?? 0); return r.end(`ms=${extra} fallo=${fallo}\n`); }
  if (url.pathname.startsWith("/media/")) {
    const base = path.join(MEDIA, path.basename(decodeURIComponent(url.pathname)));
    if (!fs.existsSync(base)) { r.writeHead(404); return r.end(); }
    const type = { ".webp": "image/webp", ".jpg": "image/jpeg", ".png": "image/png" }[path.extname(base)] ?? "application/octet-stream";
    r.writeHead(200, { "content-type": type }); return fs.createReadStream(base).pipe(r);
  }
  setTimeout(() => {
    if (fallo) { r.writeHead(fallo, { "content-type": "application/json" }); return r.end('{"message":"lab"}'); }
    const port = q.url.startsWith("/negocio/") ? 19187 : q.url.startsWith("/admin-app/") ? 19188 : 19186;
    const headers = { ...q.headers }; delete headers["accept-encoding"];
    const up = http.request({ port, host: "127.0.0.1", path: q.url, method: q.method, headers }, (a) => {
      const parts = []; a.on("data", (d) => parts.push(d)); a.on("end", () => {
        let body = Buffer.concat(parts); const h = { ...a.headers };
        if (String(h["content-type"]).includes("json")) body = Buffer.from(body.toString("utf8").replaceAll("https://media.lab.invalid/", "http://10.0.2.2:8787/media/"));
        delete h["content-length"]; delete h["transfer-encoding"];
        console.log(new Date().toISOString().slice(11, 19), q.method, a.statusCode, q.url.slice(0, 160), a.statusCode >= 400 ? body.toString("utf8").slice(0, 300) : "");
        r.writeHead(a.statusCode, h); r.end(body);
      });
    });
    up.on("error", (e) => { console.log("ERROR", q.url, e.code); r.writeHead(502); r.end(); });
    q.pipe(up);
  }, extra);
}).listen(8787, "127.0.0.1");
