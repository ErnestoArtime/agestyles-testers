// Buscador de direcciones de Ruta Habana: consulta el servicio público de AgeStyles, solo lectura.
import http from "node:http";
const API = "https://agestyles-api.eav-labs.com/store/agestyles/delivery-location";
http.createServer(async (q, r) => {
  const u = new URL(q.url, "http://x"), p = u.searchParams, reverse = u.pathname.endsWith("reverse");
  const body = reverse ? { point: { lat: +p.get("lat"), lng: +p.get("lon") } } : { query: p.get("q"), ...(p.get("area") ? { area: p.get("area") } : {}) };
  const a = await fetch(API, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) }).then((x) => x.json()).catch(() => ({ places: [] }));
  const rows = (a.places ?? []).map((x) => ({ ...x, lon: x.lng }));
  r.setHeader("content-type", "application/json"); r.end(JSON.stringify(reverse ? { place: rows[0] ?? null } : { places: rows }));
}).listen(3108, "127.0.0.1");
