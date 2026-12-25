import assert from "node:assert/strict";
import http from "node:http";
import test from "node:test";

const seen = [];
const api = http.createServer((q, r) => {
  seen.push(`${q.method} ${q.url}`);
  r.writeHead(200, { "content-type": "application/json" });
  r.end(JSON.stringify(q.url.startsWith("/store/regions") ? { regions: [{ id: "reg_1", currency_code: "usd" }] } : { foto: `http://127.0.0.1:18788/agestyles-product-media/1-a.jpg` }));
});
await new Promise((ok) => api.listen(18788, "127.0.0.1", ok));
Object.assign(process.env, { API_URL: "http://127.0.0.1:18788", PORT: "18787", SELF_URL: "http://10.0.2.2:18787" });
const { server } = await import("./guard.mjs");
const call = async (method, path) => {
  const r = await fetch(`http://127.0.0.1:18787${path}`, { method, body: method === "GET" || method === "HEAD" ? undefined : "{}" });
  return { status: r.status, body: await r.json() };
};
test.after(() => { api.close(); server.close(); api.closeAllConnections(); server.closeAllConnections(); });

test("las consultas pasan y las fotos vuelven por el filtro", async () => {
  assert.equal((await call("GET", "/store/regions")).status, 200);
  assert.equal((await call("GET", "/store/products?q=a")).body.foto, "http://10.0.2.2:18787/agestyles-product-media/1-a__w800.webp");
  assert.equal(seen.at(-1), "GET /store/products?q=a");
});
test("ninguna escritura llega a la API", async () => {
  const before = seen.length;
  for (const [method, path] of [["POST", "/auth/customer/emailpass/register"], ["POST", "/auth/customer/emailpass"], ["POST", "/store/customers"], ["POST", "/store/carts/cart_prueba/line-items"], ["POST", "/store/carts/cart_prueba/complete"], ["GET", "/store/carts/otro"], ["POST", "/store/order-quotes"], ["DELETE", "/store/x"], ["PUT", "/store/x"], ["GET", "/admin/users"], ["GET", "/negocio/vendor/sellers"], ["GET", "/store/../admin/users"], ["GET", "/store/%2e%2e%2fadmin"]])
    assert.equal((await call(method, path)).status, 403, `${method} ${path}`);
  const cart = await call("POST", "/store/carts");
  assert.deepEqual([cart.status, cart.body.cart.region_id, cart.body.cart.items], [200, "reg_1", []]);
  assert.equal((await call("POST", "/store/agestyles/events")).status, 200);
  assert.equal(seen.length, before);
});
