/**
 * Filtro de solo lectura entre la APK de prueba y la API de AgeStyles. La APK solo conoce esta
 * dirección (http://10.0.2.2:8787 desde el emulador), así que ningún agente puede crear cuentas,
 * carritos, pedidos ni estadísticas en la tienda real aunque lo intente:
 *  - GET a /store/* y a las fotos: pasan a la API.
 *  - Carrito: uno vacío inventado aquí, para que la app arranque.
 *  - Cualquier otra cosa: 403.
 */
import http from "node:http";

const API = process.env.API_URL ?? "https://agestyles-api.eav-labs.com";
const PORT = Number(process.env.PORT ?? 8787);
const SELF = process.env.SELF_URL ?? `http://10.0.2.2:${PORT}`;
const CART = "cart_prueba";
const MEDIA = new RegExp(
  `${API.replace(/[.]/g, "\\.")}(/agestyles-product-media/[A-Za-z0-9_.-]+?)(?:__w\\d+)?\\.(?:webp|jpe?g|png|avif)`,
  "gi",
);

let region = null;
const emptyCart = () => ({
  cart: { id: CART, region_id: region?.id ?? null, currency_code: region?.currency_code ?? "usd", items: [], completed_at: null, total: 0, subtotal: 0, item_total: 0, shipping_total: 0, tax_total: 0, discount_total: 0 },
});

const json = (response, status, body) => {
  response.writeHead(status, { "content-type": "application/json" });
  response.end(JSON.stringify(body));
};

export const server = http.createServer(async (request, response) => {
  request.resume();
  const url = new URL(request.url, "http://filtro");
  const path = url.pathname;
  const reading = request.method === "GET" || request.method === "HEAD";
  console.log(new Date().toISOString(), request.method, path);
  // La normalización de URL ya resolvió «..»; se rechazan separadores codificados.
  if (/%2f|%5c|%2e/i.test(path)) return json(response, 403, { message: "Ruta no permitida" });
  if (request.method === "POST" && path === "/store/carts") return json(response, 200, emptyCart());
  if (path === `/store/carts/${CART}` && (reading || request.method === "POST")) return json(response, 200, emptyCart());
  if (path.startsWith("/store/carts")) return json(response, 403, { type: "not_allowed", message: "El carrito está desactivado en esta prueba." });
  // Statistics are optional for the app: accept and drop them.
  if (path === "/store/agestyles/events") return json(response, 200, {});
  if (!reading || !(path.startsWith("/store/") || path.startsWith("/agestyles-product-media/"))) {
    return json(response, 403, { type: "not_allowed", message: "Desactivado en esta prueba: no se crean cuentas ni pedidos." });
  }
  try {
    const headers = {};
    for (const name of ["x-publishable-api-key", "accept", "accept-language"]) if (request.headers[name]) headers[name] = request.headers[name];
    const answer = await fetch(API + path + url.search, { method: request.method, headers, redirect: "manual", signal: AbortSignal.timeout(30_000) });
    const type = answer.headers.get("content-type") ?? "application/octet-stream";
    let body = Buffer.from(await answer.arrayBuffer());
    if (type.includes("json")) {
      const text = body.toString("utf8").replace(MEDIA, `${SELF}$1__w800.webp`);
      if (path === "/store/regions" && answer.ok) region = JSON.parse(text).regions?.[0] ?? region;
      body = Buffer.from(text);
    }
    response.writeHead(answer.status, { "content-type": type });
    response.end(request.method === "HEAD" ? undefined : body);
  } catch (error) {
    json(response, 502, { message: `La API no respondió: ${error.name}` });
  }
});
server.listen(PORT, process.env.HOST ?? "127.0.0.1", () => console.log(`filtro listo en ${PORT}`));
