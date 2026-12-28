// Procesos de negocio completos por las pasarelas reales, contra la base ficticia del laboratorio.
import { readFileSync } from "node:fs";
import { execFileSync } from "node:child_process";
const L = "http://127.0.0.1:8787", N = L + "/negocio", A = L + "/admin-app";
const KEY = "pk_1ab0000000000000000000000000000000000000000000000000000000000001";
const cuentas = readFileSync(process.env.T + "/cuentas.txt", "utf8").trim().split("\n").map((l) => JSON.parse(l.slice(l.indexOf("{"))));
const sql = (q) => execFileSync("docker", ["exec", "pg", "psql", "-U", "agestyles_lab", "-d", "agestyles_mercur_lab", "-XAt", "-c", q], { encoding: "utf8" }).trim();
const X = Date.now().toString(36).toUpperCase().slice(-5); let bien = 0; const malos = [];
const ok = (nombre, cond, detalle = "") => { if (cond) { bien++; console.log("  ✔", nombre); } else { malos.push(nombre); console.log("  ✖", nombre, typeof detalle === "string" ? detalle : JSON.stringify(detalle)?.slice(0, 400)); } return cond; };
async function pide(url, { method = "GET", body, h = {} } = {}) {
  const r = await fetch(url, { method, headers: { "x-publishable-api-key": KEY, ...h, ...(body ? { "content-type": "application/json" } : {}) }, body: body ? JSON.stringify(body) : undefined });
  const texto = await r.text(); let d; try { d = JSON.parse(texto); } catch { d = texto; }
  if (r.status === 429) { console.log("  (límite de peticiones: espero)"); await espera(61); return pide(url, { method, body, h }); }
  return { s: r.status, d };
}
const espera = (s) => new Promise((f) => setTimeout(f, s * 1000));
const P = (url, body, h, method = "POST") => pide(url, { method, body, h });
const SOLO = process.env.SOLO?.split(",");
const bloque = async (titulo, f) => { if (SOLO && !SOLO.includes(titulo.split(".")[0])) return; console.log("\n" + titulo); try { await f(); } catch (e) { ok(titulo + " (se interrumpió)", false, String(e.message ?? e)); } };
const api = "http://127.0.0.1:19081"; // las altas de sesión van directas: la pasarela limita a 8 por minuto
async function tienda(slug, rol = "Propietario") {
  const c = cuentas.find((x) => x.email.includes(`demo-${slug}@`));
  const { d } = await P(api + "/auth/member/emailpass", { email: c.email, password: c.password });
  const h = { authorization: `Bearer ${d.token}` };
  const { d: s } = await pide(N + "/vendor/sellers?limit=50", { h });
  const m = (s.seller_members ?? s.members ?? [])[0]; const id = m?.seller?.id ?? m?.seller_id;
  return { id, h: { ...h, "x-seller-id": id } };
}
async function comprador(nombre) {
  const email = `${nombre}-${Date.now()}@lab.example`, password = "Laboratorio-2026";
  const reg = await P(api + "/auth/customer/emailpass/register", { email, password });
  await P(L + "/store/customers", { email, first_name: nombre, last_name: "Prueba" }, { authorization: `Bearer ${reg.d.token}` });
  const { d } = await P(api + "/auth/customer/emailpass", { email, password });
  return { email, h: { authorization: `Bearer ${d.token}` } };
}
const admin = await (async () => { const { d } = await P(api + "/auth/user/emailpass", { email: "admin@lab.example", password: "Laboratorio-2026" }); return { authorization: `Bearer ${d.token}` }; })();
const moda = await tienda("moda-malecon"), bodega = await tienda("bodega"), gestor = await tienda("moda-gestor"), lectura = await tienda("jugueteria-lectura"), almacen = await tienda("electrohogar-almacen"), belleza = await tienda("belleza");
const region = (await pide(L + "/store/regions")).d.regions[0].id;
const ofertas = async (id) => (await pide(`${L}/store/offers?region_id=${region}&seller_id=${id}&limit=100&fields=%2Bin_stock,%2Binventory_quantity,%2Bcalculated_price`)).d.offers ?? [];
const stock = (sku) => { const [a, b] = sql(`select l.stocked_quantity, l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='${sku}' and l.deleted_at is null`).split("|").map(Number); return { fisico: a, reservado: b }; };
const dir = { first_name: "Ana", last_name: "Prueba", address_1: "Calle 13 #51", city: "Plaza de la Revolución", province: "La Habana", country_code: "cu", phone: "51234567" };
async function compra(quien, lineas, { envio = "delivery", cupon, codigo } = {}) {
  const h = quien?.h ?? {};
  let c = (await P(L + "/store/carts", { region_id: region }, h)).d.cart;
  for (const [o, n] of lineas) { const r = await P(`${L}/store/carts/${c.id}/line-items?fields=%2Bitems.*`, { offer_id: o.id, quantity: n }, h); if (r.s !== 200) return { error: r }; }
  if (quien) await P(`${L}/store/carts/${c.id}/customer`, {}, h);
  await P(`${L}/store/carts/${c.id}`, { email: quien?.email ?? "invitado@lab.example", shipping_address: dir, billing_address: dir, ...(codigo ? { metadata: { agent_code: codigo, agestyles_agent_code: codigo } } : {}) }, h);
  let cup; if (cupon) cup = await P(L + "/store/agestyles/cart-coupon", { cart_id: c.id, code: cupon }, h);
  const { d: env } = await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h });
  const opciones = env.shipping_options ?? {};
  for (const lista of Object.values(opciones)) {
    const o = lista.find((x) => (envio === "delivery" ? /domicilio/i : /recogida/i).test(x.name)) ?? lista[0];
    const r = await P(`${L}/store/carts/${c.id}/shipping-methods`, { option_id: o.id }, h); if (r.s !== 200) return { error: r };
  }
  c = (await pide(`${L}/store/carts/${c.id}`, { h })).d.cart;
  const pc = (await P(L + "/store/payment-collections", { cart_id: c.id }, h)).d.payment_collection;
  await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, h);
  const fin = await P(`${L}/store/carts/${c.id}/complete?fields=id,orders.id,orders.display_id,orders.seller.id`, {}, h);
  return { cart: c, cup, opciones, fin, grupo: fin.d.order_group };
}
const pedidoDe = (g, t) => g.orders.find((o) => o.seller?.id === t.id);
const avanza = async (t, id, items, loc) => {
  const u = `${N}/vendor/agestyles/orders/${id}/fulfillments`; const pasos = [];
  pasos.push((await P(u, { action: "start", location_id: loc, items }, t.h)).s);
  const f = (await pide(`${N}/vendor/orders/${id}?fields=id,fulfillments.id`, { h: t.h })).d.order.fulfillments[0].id;
  for (const action of ["ready", "dispatch", "deliver"]) pasos.push((await P(u, { action, fulfillment_id: f }, t.h)).s);
  return pasos;
};
const contacto = async (t, whatsapp = "+5351234567") => { const { info } = (await pide(N + "/vendor/agestyles/store-info", { h: t.h })).d; return P(N + "/vendor/agestyles/store-info", { ...info, whatsapp, phones: whatsapp ? info.phones : [] }, t.h); };
const almacenDe = async (t) => (await pide(N + "/vendor/stock-locations?limit=10&fields=id,name", { h: t.h })).d.stock_locations[0].id;
const ana = await comprador("ana"), luis = await comprador("luis");
const om = await ofertas(moda.id), ob = await ofertas(bodega.id);
const vm = om.filter((o) => o.inventory_quantity >= 3)[0], vb = ob.filter((o) => o.inventory_quantity >= 3)[0];
let doble;

await bloque("1. Compra en dos tiendas a la vez", async () => {
  const antes = stock(vm.sku);
  doble = await compra(ana, [[vm, 2], [vb, 1]]);
  if (!ok("la compra termina", doble.grupo?.orders?.length === 2, doble.error?.d ?? doble.fin?.d)) return;
  ok("cada pedido lleva número y tienda", doble.grupo.orders.every((o) => o.display_id && o.seller?.id), doble.grupo);
  const esperado = 2 * vm.calculated_price.calculated_amount + vb.calculated_price.calculated_amount + doble.cart.shipping_total;
  ok("el total es productos + envíos", Math.abs(doble.cart.total - esperado) < 0.01, { total: doble.cart.total, esperado });
  ok("reserva las unidades sin descontarlas aún", stock(vm.sku).reservado === antes.reservado + 2 && stock(vm.sku).fisico === antes.fisico, { antes, ahora: stock(vm.sku) });
  const de = async (t, id) => (await pide(`${N}/vendor/orders/${id}?fields=id,total,subtotal,shipping_total`, { h: t.h }));
  const m = pedidoDe(doble.grupo, moda), b = pedidoDe(doble.grupo, bodega);
  ok("cada tienda ve su pedido", (await de(moda, m.id)).s === 200 && (await de(bodega, b.id)).s === 200);
  ok("ninguna ve el de la otra", (await de(moda, b.id)).s >= 400 && (await de(bodega, m.id)).s >= 400);
  const o = (await de(moda, m.id)).d.order; ok("subtotal − envío = productos", Math.abs(o.subtotal - o.shipping_total - 2 * vm.calculated_price.calculated_amount) < 0.01, o);
  ok("otro comprador no ve el grupo", (await pide(`${L}/store/order-groups/${doble.grupo.id}`, { h: luis.h })).s >= 400);
});

await bloque("2. Pago manual: comprobante, rechazo, reenvío y verificación", async () => {
  const m = pedidoDe(doble.grupo, moda); const total = (await pide(`${N}/vendor/orders/${m.id}?fields=id,total`, { h: moda.h })).d.order.total;
  const u = `${L}/store/orders/${m.id}/manual-payments`; const est = async (t = moda) => (await pide(`${N}/vendor/agestyles/order-payments?order_id=${m.id}`, { h: t.h }));
  ok("sin comprobante la tienda no ve ninguno", (await est()).d.order_payments?.length === 0, (await est()));
  ok("un importe mayor se rechaza", (await P(u, { amount: total + 1, currency_code: "usd", method: "transfer", reference: "MAL", seller_id: moda.id }, ana.h)).s === 400);
  const p1 = await P(u, { amount: total, currency_code: "usd", method: "transfer", reference: "LAB-1", seller_id: moda.id }, ana.h);
  if (!ok("se envía el comprobante", p1.s === 201, p1)) return;
  ok("no se puede enviar otro a la vez", (await P(u, { amount: total, currency_code: "usd", method: "transfer", reference: "LAB-1b", seller_id: moda.id }, ana.h)).s >= 400);
  ok("la tienda ve «en revisión»", (await est()).d.order_payments[0]?.status === "pending");
  ok("la otra tienda no lo ve", (await est(bodega)).d.order_payments?.length === 0);
  ok("administración lo rechaza con motivo", (await P(`${A}/admin/manual-payments/${p1.d.manual_payment.id}/reject`, { reason: "No llegó" }, admin)).s === 200);
  ok("la tienda ve «rechazado»", (await est()).d.order_payments[0]?.status === "rejected");
  const p2 = await P(u, { amount: total, currency_code: "usd", method: "transfer", reference: "LAB-2", seller_id: moda.id }, ana.h);
  ok("el comprador puede reenviarlo", p2.s === 201, p2);
  ok("administración lo verifica", (await P(`${A}/admin/manual-payments/${p2.d.manual_payment?.id}/verify`, {}, admin)).s === 200);
  ok("la tienda ve «cobrado»", (await est()).d.order_payments[0]?.status === "verified");
});

await bloque("3. Preparar, despachar, entregar y seguimiento", async () => {
  const m = pedidoDe(doble.grupo, moda); const d = (await pide(`${N}/vendor/orders/${m.id}?fields=id,items.id,items.quantity`, { h: moda.h })).d.order;
  const antes = stock(vm.sku); const loc = await almacenDe(moda);
  ok("solo lectura no puede preparar", (await P(`${N}/vendor/agestyles/orders/${m.id}/fulfillments`, { action: "start", location_id: loc, items: d.items.map((i) => ({ id: i.id, quantity: i.quantity })) }, { ...lectura.h, "x-seller-id": moda.id })).s >= 400);
  const pasos = await avanza(moda, m.id, d.items.map((i) => ({ id: i.id, quantity: i.quantity })), loc);
  ok("las cuatro etapas avanzan", pasos.every((s) => s < 300), pasos);
  const ahora = stock(vm.sku); ok("al preparar se descuenta y se libera la reserva", ahora.fisico === antes.fisico - 2 && ahora.reservado === antes.reservado - 2, { antes, ahora });
  const t = await pide(`${L}/store/orders/${m.id}/tracking`, { h: ana.h }); ok("el comprador ve la entrega", t.s === 200 && /deliver/i.test(JSON.stringify(t.d)), t);
  ok("nadie más ve el seguimiento", (await pide(`${L}/store/orders/${m.id}/tracking`, { h: luis.h })).s >= 400);
  const r = await pide(`${A}/admin/agestyles/orders/${m.id}/returns`, { h: admin }); const l = r.d.lines?.[0];
  if (ok("administración puede devolver lo entregado", !!l, r)) {
    const x = await P(`${A}/admin/agestyles/orders/${m.id}/returns`, { item_id: l.id, quantity: 1, remaining: l.remaining, reason: "Talla equivocada" }, admin);
    ok("la devolución se registra", x.s === 200, x); ok("la unidad vuelve al stock", stock(vm.sku).fisico === ahora.fisico + 1, stock(vm.sku));
    ok("no se puede devolver más de lo entregado", (await P(`${A}/admin/agestyles/orders/${m.id}/returns`, { item_id: l.id, quantity: 5, remaining: 1, reason: "De más" }, admin)).s === 400);
  }
});

await bloque("4. Última unidad: dos compradores a la vez", async () => {
  const u = om.find((o) => o.inventory_quantity === 1) ?? ob.find((o) => o.inventory_quantity === 1);
  if (!ok("hay un artículo con una unidad", !!u)) return;
  const [a, b] = await Promise.all([compra(ana, [[u, 1]]), compra(luis, [[u, 1]])]);
  const g = [a, b].filter((x) => x.grupo).length; ok("solo uno la compra", g === 1, { logrados: g, a: a.error?.d ?? a.fin?.d?.message, b: b.error?.d ?? b.fin?.d?.message });
  const s = stock(u.sku); ok("no queda reservado de más", s.reservado <= s.fisico, s);
  ok("pedir más de lo que hay se rechaza", !!(await compra(luis, [[vb, 9999]])).error);
});

await bloque("5. Cupones", async () => {
  const u = N + "/vendor/agestyles/coupons";
  const c = await P(u, { code: `LAB10${X}`, kind: "percent", value: 10, min_subtotal: 5, max_uses: 5, per_buyer: 1 }, moda.h); ok("la tienda crea un cupón", c.s === 200, c);
  ok("un cupón del 200 % se rechaza", (await P(u, { code: "LOCO", kind: "percent", value: 200 }, moda.h)).s === 400);
  ok("el gestor no puede crear cupones", (await P(u, { code: "GEST", kind: "percent", value: 10 }, gestor.h)).s >= 400);
  const otra = (await ofertas(moda.id)).filter((o) => o.inventory_quantity >= 2 && o.id !== vm.id)[0]; const v = (await ofertas(bodega.id)).filter((o) => o.inventory_quantity >= 2)[0];
  const x = await compra(luis, [[otra, 1], [v, 1]], { cupon: `lab10${X}`.toLowerCase() }); const esperado = otra.calculated_price.calculated_amount * 0.1;
  ok("descuenta solo en su tienda", x.cup?.s === 200 && Math.abs(x.cart?.discount_total - esperado) < 0.02, { cup: x.cup, desc: x.cart?.discount_total, esperado });
  ok("la compra con cupón termina", !!x.grupo, x.fin?.d);
  const y = await compra(luis, [[otra, 1]], { cupon: `LAB10${X}` }); ok("no se puede usar dos veces", y.cup?.s >= 400, y.cup);
  await P(u, { code: `LAB10${X}`, active: false }, moda.h); const z = await compra(ana, [[vb, 1]], { cupon: `LAB10${X}` }); ok("en pausa deja de servir", z.cup?.s >= 400, z.cup);
});

await bloque("6. Gestor de venta: código, comisión y retiro", async () => {
  const ag = (await pide(N + "/vendor/agestyles/sales-agents", { h: moda.h })).d.sales_agents?.find((a) => a.code === "DEMOMODA"); if (!ok("existe el gestor DEMOMODA", !!ag)) return;
  ok("el código es válido para el comprador", (await pide(L + "/store/agestyles/sales-agents/DEMOMODA")).s === 200);
  const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 2)[0]; const x = await compra(ana, [[o, 1]], { codigo: "DEMOMODA" }); if (!ok("la compra con código termina", !!x.grupo, x.fin?.d ?? x.error)) return;
  await espera(6); const saldo = async (t = gestor) => (await pide(N + "/vendor/agestyles/commissions/balance", { h: t.h })).d; const s0 = await saldo();
  const id = pedidoDe(x.grupo, moda).id, total = (await pide(`${N}/vendor/orders/${id}?fields=id,total`, { h: moda.h })).d.order.total;
  const p = await P(`${L}/store/orders/${id}/manual-payments`, { amount: total, currency_code: "usd", method: "cash", reference: "COM", seller_id: moda.id }, ana.h);
  await P(`${A}/admin/manual-payments/${p.d.manual_payment?.id}/verify`, {}, admin); await espera(8); const s1 = await saldo();
  const n = (s) => Number(s.balance?.available ?? s.available ?? s.balance ?? 0); const esperado = o.calculated_price.calculated_amount * 0.08;
  ok("la comisión (8 %) llega solo al verificar el pago", Math.abs(n(s1) - n(s0) - esperado) < 0.02, { s0, s1, esperado });
  ok("no puede retirar más de lo que tiene", (await P(N + "/vendor/agestyles/commission-withdrawals", { amount: n(s1) + 50 }, gestor.h)).s === 400);
  const w = await P(N + "/vendor/agestyles/commission-withdrawals", { amount: Math.round(n(s1) * 50) / 100 }, gestor.h); ok("pide un retiro", w.s === 201, w);
  ok("no se lo puede aprobar a sí mismo", (await P(`${N}/vendor/agestyles/commission-withdrawals/${w.d.commission_withdrawal?.id}`, { status: "paid" }, gestor.h)).s === 403);
  ok("la dueña lo paga", (await P(`${N}/vendor/agestyles/commission-withdrawals/${w.d.commission_withdrawal?.id}`, { status: "paid" }, moda.h)).s === 200);
});

await bloque("7. Avísame cuando vuelva", async () => {
  const i = om.find((o) => o.inventory_quantity === 0) ?? (await ofertas(belleza.id)).find((o) => o.inventory_quantity === 0); if (!ok("hay un producto agotado", !!i)) return; const t = om.includes(i) ? moda : belleza;
  await P(A + "/admin/agestyles/restock-alerts", { product_id: i.product_id, enabled: true }, admin);
  ok("el comprador pide el aviso", (await P(L + "/store/agestyles/restock-alerts", { product_id: i.product_id, variant_id: i.variant_id }, ana.h)).s === 200);
  const item = sql(`select i.id||'|'||l.location_id from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='${i.sku}'`).split("|"); const antes = (await pide(L + "/store/agestyles/notifications?limit=50", { h: ana.h })).d;
  const mov = await P(N + "/vendor/agestyles/inventory-movements", { inventory_item_id: item[0], location_id: item[1], type: "alta", quantity: 3 }, t.h); ok("la tienda da de alta 3 unidades", mov.s < 300, mov);
  let n; for (let i = 0; i < 33; i++) { await espera(10); n = (await pide(L + "/store/agestyles/notifications?limit=50", { h: ana.h })).d; if (/stock|vuelve|disponible/i.test(JSON.stringify(n))) break; } n = (await pide(L + "/store/agestyles/notifications?limit=50", { h: ana.h })).d; ok("le llega el aviso", /disponible|vuelve|volvi/i.test(JSON.stringify(n)) && (n.count ?? 0) > (antes.count ?? 0), n);
});

await bloque("8. Movimientos de inventario", async () => {
  const [item, loc] = sql(`select i.id||'|'||l.location_id from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='${vb.sku}'`).split("|"); const u = N + "/vendor/agestyles/inventory-movements"; const m = (body, t = bodega) => P(u, { inventory_item_id: item, location_id: loc, ...body }, t.h); const a = stock(vb.sku);
  ok("alta de 2", (await m({ type: "alta", quantity: 2 })).s < 300 && stock(vb.sku).fisico === a.fisico + 2); ok("baja de 2", (await m({ type: "baja", quantity: 2 })).s < 300 && stock(vb.sku).fisico === a.fisico);
  ok("no deja bajar de cero", (await m({ type: "baja", quantity: 99999 })).s >= 400); ok("un ajuste sin motivo se rechaza", (await m({ type: "ajuste", quantity: 1 })).s >= 400);
  const s = stock(vb.sku); if (s.reservado > 0) ok("no deja ajustar por debajo de lo reservado", (await m({ type: "ajuste", quantity: s.reservado - 1, reason: "conteo" })).s >= 400, { s, ahora: stock(vb.sku) });
  ok("otra tienda no puede moverlo", (await m({ type: "alta", quantity: 1 }, moda)).s >= 400); ok("exporta el historial", (await pide(u + "/export", { h: bodega.h })).s === 200);
});

await bloque("9. Producto: alta, revisión, edición y retirada", async () => {
  const cat = (await pide(N + "/vendor/product-categories?limit=50&fields=id,name", { h: gestor.h })).d.product_categories ?? (await pide(N + "/vendor/product-categories?limit=50&fields=id,name", { h: moda.h })).d.product_categories;
  const n = await P(N + "/vendor/agestyles/products", { title: "Camisa de prueba", description: "Lab", categories: [{ id: cat.find((c) => /hombre/i.test(c.name))?.id ?? cat[0].id }], attributes: [{ title: "Talla", values: ["S", "M"], is_variant_axis: true }], variants: [{ title: "S", options: { Talla: "S" } }, { title: "M", options: { Talla: "M" } }] }, moda.h);
  if (!ok("la dueña crea un producto", n.s === 201, n)) return; const id = n.d.product.id; console.log("    estado:", n.d.product.status);
  const u = `${N}/vendor/agestyles/products/${id}/changes`; const v = (await pide(`${N}/vendor/products/${id}?fields=id,variants.id,variants.title`, { h: moda.h })).d.product.variants;
  const e = await P(u, { title: "Camisa editada", variants: { update: [{ id: v[0].id, sku: `LAB-S-${X}` }], remove: [v[1].id] } }, moda.h); ok("edita nombre, SKU y retira una talla a la vez", e.s < 300, e);
  const dos = await P(N + "/vendor/agestyles/products", { title: "Otra camisa", variants: [{ title: "Default" }] }, bodega.h); const vdos = (await pide(`${N}/vendor/products/${dos.d.product.id}?fields=id,variants.id`, { h: bodega.h })).d.product.variants[0].id; const usado = sql("select sku from product_variant where sku is not null and deleted_at is null limit 1");
  if (usado) { const c = await P(`${N}/vendor/agestyles/products/${dos.d.product.id}/changes`, { variants: { update: [{ id: vdos, sku: usado }] } }, bodega.h); ok("un SKU repetido se rechaza al enviarlo", c.s === 400 && /SKU/.test(c.d.message), c); }
  if (e.d.status === "pending") {
    ok("avisa de que hay cambios en revisión", (await pide(u, { h: moda.h })).d.pending === true); ok("un segundo cambio se rechaza con mensaje claro", /en revisión/.test((await P(u, { title: "Otra" }, moda.h)).d.message ?? ""));
    const c = (await pide(A + "/admin/product-changes?limit=50", { h: admin })).d.product_changes.find((x) => x.product_id === id); ok("aparece en revisión de administración", !!c); ok("administración lo aprueba", (await P(`${A}/admin/product-changes/${c?.id}/confirm`, {}, admin)).s === 200);
  }
  const f = (await pide(`${N}/vendor/products/${id}?fields=id,title,variants.id,variants.sku`, { h: moda.h })).d.product; ok("queda aplicado", f.title === "Camisa editada" && f.variants.length === 1 && f.variants[0].sku === `LAB-S-${X}`, f);
  ok("otra tienda no puede editarlo", (await P(u, { title: "Robado" }, bodega.h)).s >= 400, (await pide(`${N}/vendor/products/${id}?fields=id,title`, { h: moda.h })).d);
  ok("el gestor de almacén no puede editar productos", (await P(u, { title: "x" }, { ...almacen.h })).s >= 400);
});

await bloque("10. Tienda solo catálogo y tienda suspendida", async () => {
  const oB = (await ofertas(belleza.id)).find((o) => o.inventory_quantity > 0); const v = await P(N + "/vendor/agestyles/sales-mode", { mode: "catalog_whatsapp", sales_mode: "catalog_whatsapp" }, belleza.h); ok("activa «solo catálogo» (necesita WhatsApp)", v.s === 200 || /whatsapp/i.test(v.d.message ?? ""), v);
  if (v.s === 200) ok("no admite carrito", !!(await compra(ana, [[oB, 1]])).error); await P(N + "/vendor/agestyles/sales-mode", { mode: "marketplace", sales_mode: "marketplace" }, belleza.h);
  ok("administración la suspende", (await P(`${A}/admin/sellers/${belleza.id}/suspend`, {}, admin)).s === 200); const d = (await pide(L + "/store/agestyles/store-directory")).d.stores; ok("desaparece del directorio", !d.some((s) => s.id === belleza.id));
  ok("sus productos no se pueden comprar", !!(await compra(ana, [[oB, 1]])).error || !(await compra(ana, [[oB, 1]])).grupo); const cat = await pide(`${L}/store/agestyles/catalog?region_id=${region}&limit=100`); ok("sus productos salen del catálogo", !JSON.stringify(cat.d).includes(belleza.id));
  ok("se reactiva", (await P(`${A}/admin/sellers/${belleza.id}/unsuspend`, {}, admin)).s === 200);
});

await bloque("11. Seguir tienda, direcciones y permisos", async () => {
  ok("sigue una tienda", (await P(`${L}/store/agestyles/store-follows`, { seller_id: moda.id }, luis.h)).s < 300); ok("deja de seguirla", (await pide(`${L}/store/agestyles/store-follows/${moda.id}`, { method: "DELETE", h: luis.h })).s < 300);
  const a = await P(L + "/store/customers/me/addresses", { ...dir, address_name: "Casa" }, luis.h); ok("guarda una dirección", a.s === 200, a); ok("un invitado no ve direcciones", (await pide(L + "/store/customers/me/addresses")).s === 401);
  ok("solo lectura no registra movimientos", (await P(N + "/vendor/agestyles/inventory-movements", { inventory_item_id: "x", location_id: "x", type: "alta", quantity: 1 }, lectura.h)).s >= 400);
  ok("el almacén no ve pedidos", (await pide(N + "/vendor/orders?limit=1", { h: almacen.h })).s === 403); ok("una tienda no entra en administración", (await pide(A + "/admin/orders", { h: moda.h })).s === 401);
});

await bloque("12. Poner a la venta un producto nuevo", async () => {
  const crea = (title, status) => P(N + "/vendor/agestyles/products", { title, description: "Lab", attributes: [{ title: "Talla", values: ["S", "M"], is_variant_axis: true }], variants: [{ title: "S", options: { Talla: "S" } }, { title: "M", options: { Talla: "M" } }] }, moda.h);
  const n = await crea("Pulóver de laboratorio"); const id = n.d.product.id, u = `${N}/vendor/agestyles/products/${id}/changes`; const lee = async () => (await pide(u, { h: moda.h })).d;
  const v = (await pide(`${N}/vendor/products/${id}?fields=id,variants.id,variants.title`, { h: moda.h })).d.product.variants; const S = v.find((x) => x.title === "S").id, M = v.find((x) => x.title === "M").id;
  const rep = await crea("Pulóver de laboratorio"); ok("admite otro producto con el mismo nombre", rep.s === 201, rep);
  ok("empieza sin precio", (await lee()).sale?.every((r) => r.price === null && r.available === null), await lee());
  ok("precio 0 se rechaza", (await P(u, { sale: [{ variant_id: S, price: 0 }] }, moda.h)).s === 400); ok("otra tienda no puede ponerle precio", (await P(u, { sale: [{ variant_id: S, price: 1 }] }, bodega.h)).s >= 400); ok("el gestor sin permiso tampoco", (await P(u, { sale: [{ variant_id: S, price: 1 }] }, gestor.h)).s >= 400);
  const r = await Promise.all([1, 2].map(() => P(u, { sale: [{ variant_id: S, price: 20, stock: 5 }, { variant_id: M, price: 22.5 }] }, moda.h))); ok("doble toque: guarda una sola vez", r.some((x) => x.s === 200) && sql(`select count(*) from offer where product_id='${id}' and deleted_at is null`) === "2", r.map((x) => [x.s, x.d.message]));
  const e = (await lee()).sale; ok("precio y existencias quedan", e.find((x) => x.variant_id === S)?.price === 20 && e.find((x) => x.variant_id === S)?.available === 5 && e.find((x) => x.variant_id === M)?.available === 0, e);
  const h = await pide(N + "/vendor/agestyles/inventory-movements?limit=5", { h: moda.h }); ok("las existencias iniciales salen en Movimientos", h.d.inventory_movements?.some((m) => m.reason === "Existencias iniciales" && m.quantity_after === 5), h.d);
  await espera(2); const of = (await pide(`${L}/store/offers?region_id=${region}&product_id=${id}&fields=%2Bin_stock,%2Binventory_quantity,%2Bcalculated_price`)).d.offers; const oS = of?.find((o) => o.variant_id === S); ok("se ve en la Tienda con su precio", oS?.calculated_price?.calculated_amount === 20 && oS.inventory_quantity === 5, of);
  await espera(61); ok("sale en el catálogo", JSON.stringify((await pide(`${L}/store/agestyles/catalog?region_id=${region}&q=laboratorio&limit=20`)).d).includes(id));
  const c = await compra(ana, [[oS, 2]]); ok("se puede comprar", !!c.grupo && c.cart.item_total === 40, c.fin?.d ?? c.error); ok("baja lo disponible", (await lee()).sale.find((x) => x.variant_id === S).available === 3, (await lee()).sale);
  ok("sin existencias no se compra la M", !!(await compra(ana, [[of.find((o) => o.variant_id === M), 1]])).error);
  ok("cambia el precio", (await P(u, { sale: [{ variant_id: S, price: 25.5 }] }, moda.h)).s === 200); const f = (await lee()).sale.find((x) => x.variant_id === S); ok("solo cambia el precio, no las existencias", f.price === 25.5 && f.available === 3, f);
  await espera(2); ok("la Tienda cobra el nuevo", (await pide(`${L}/store/offers?region_id=${region}&product_id=${id}&fields=%2Bcalculated_price`)).d.offers.find((o) => o.variant_id === S).calculated_price.calculated_amount === 25.5);
  const g = pedidoDe(c.grupo, moda); ok("el pedido hecho conserva su precio", (await pide(`${N}/vendor/orders/${g.id}?fields=id,items.unit_price`, { h: moda.h })).d.order.items[0].unit_price === 20);
});

await bloque("14. Dos productos distintos de una tienda", async () => {
  for (const [t, lista] of [[moda, om], [bodega, ob]]) {
    const [x, y] = lista.filter((o) => o.inventory_quantity >= 5 && o.product_id).filter((o, i, l) => l.findIndex((q) => q.product_id === o.product_id) === i).slice(-2);
    if (!ok("hay dos productos", !!y)) continue;
    const ax = stock(x.sku), ay = stock(y.sku);
    const c = await compra(luis, [[x, 2], [y, 1]]); if (!ok("la compra termina", !!c.grupo, c.error?.d ?? c.fin?.d)) continue;
    const rx = stock(x.sku), ry = stock(y.sku);
    ok("reserva 2 y 1, sin cruzarse", rx.reservado === ax.reservado + 2 && ry.reservado === ay.reservado + 1, { ax, rx, ay, ry });
    const id = c.grupo.orders[0].id; const d = (await pide(`${N}/vendor/orders/${id}?fields=id,items.id,items.quantity`, { h: t.h })).d.order;
    const pasos = await avanza(t, id, d.items.map((i) => ({ id: i.id, quantity: i.quantity })), await almacenDe(t));
    ok("se prepara, despacha y entrega", pasos.every((e) => e < 300), pasos);
    const fx = stock(x.sku), fy = stock(y.sku); ok("descuenta lo de cada producto", fx.fisico === ax.fisico - 2 && fy.fisico === ay.fisico - 1 && fx.reservado === ax.reservado && fy.reservado === ay.reservado, { fx, fy });
  }
});

await bloque("15. Intento repetido tras perder la respuesta", async () => {
  const loc = await almacenDe(moda), o = om.filter((e) => e.inventory_quantity >= 5)[0], a = stock(o.sku);
  const venta = { location_id: loc, payment_method: "cash", lines: [{ offer_id: o.id, quantity: 1, unit_price: 10 }], request_id: "lab-venta-" + X };
  const [v1, v2] = await Promise.all([P(N + "/vendor/agestyles/agent-sales", venta, moda.h), P(N + "/vendor/agestyles/agent-sales", venta, moda.h)]);
  ok("dos envíos a la vez son una venta", v1.s === 201 && v1.d.agent_sale?.id === v2.d.agent_sale?.id, { v1, v2 });
  ok("y una unidad menos", stock(o.sku).fisico === a.fisico - 1, stock(o.sku));
  const item = sql(`select id from inventory_item where sku='${o.sku}' and deleted_at is null`);
  const mov = { inventory_item_id: item, location_id: loc, type: "alta", quantity: 1, request_id: "lab-alta-" + X };
  const m1 = await P(N + "/vendor/agestyles/inventory-movements", mov, moda.h), m2 = await P(N + "/vendor/agestyles/inventory-movements", mov, moda.h);
  ok("el movimiento repetido es el mismo", m1.s === 201 && m1.d.inventory_movement?.id === m2.d.inventory_movement?.id, { m1, m2 });
  ok("y suma una sola vez", stock(o.sku).fisico === a.fisico, stock(o.sku));
  ok("el historial dice el producto", / · /.test(m1.d.inventory_movement?.title ?? "") || !/^(S|M|L|XL)\b/.test(m1.d.inventory_movement?.title ?? ""), m1.d);
});

await bloque("16. Gestor de pedidos", async () => {
  const r = await pide(N + "/vendor/orders?limit=5&fields=id", { h: gestor.h }); ok("ve los pedidos de su tienda", r.s === 200 && r.d.orders?.length > 0, r);
  ok("no edita productos", (await P(N + "/vendor/agestyles/products", { title: "No" }, gestor.h)).s >= 400);
  ok("no mueve existencias", (await P(N + "/vendor/agestyles/inventory-movements", { inventory_item_id: "iitem_x", location_id: "sloc_x", type: "alta", quantity: 1 }, gestor.h)).s === 403);
  ok("no ve el equipo", (await pide(`${N}/vendor/sellers/${gestor.id}/members`, { h: gestor.h })).s >= 400);
});

await bloque("17. Tienda recién aprobada, sin almacén", async () => {
  await contacto(belleza);
  const tabla = (con) => sql(`select table_name from information_schema.columns where column_name='${con}' and table_name in (select table_name from information_schema.columns where column_name='seller_id') and table_name like '%seller%' limit 1`);
  const almacenes = tabla("stock_location_id"), envios = tabla("shipping_option_id");
  for (const t of [almacenes, envios]) sql(`update "${t}" set deleted_at=now() where seller_id='${belleza.id}'`);
  const cuenta = (t) => Number(sql(`select count(*) from "${t}" where seller_id='${belleza.id}' and deleted_at is null`));
  const n = await P(N + "/vendor/agestyles/products", { title: "Esmalte " + X, description: "Lab", variants: [{ title: "Única" }] }, belleza.h); if (!ok("crea el producto", n.s === 201, n)) return;
  const id = n.d.product.id, u = `${N}/vendor/agestyles/products/${id}/changes`; const v = (await pide(`${N}/vendor/products/${id}?fields=id,variants.id`, { h: belleza.h })).d.product.variants[0].id;
  const r = await Promise.all([1, 2].map(() => P(u, { sale: [{ variant_id: v, price: 12, stock: 5 }] }, belleza.h))); ok("le pone precio y existencias", r.some((x) => x.s === 200), r);
  ok("se crea un solo almacén", cuenta(almacenes) === 1); ok("con forma de entrega", cuenta(envios) >= 1, cuenta(envios));
  await espera(2); const o = (await pide(`${L}/store/offers?region_id=${region}&product_id=${id}&fields=%2Bin_stock,%2Binventory_quantity,%2Bcalculated_price`)).d.offers?.[0];
  const c = await compra(ana, [[o, 2]], { envio: "pickup" }); if (!ok("un comprador lo compra", !!c.grupo, c.fin?.d ?? c.error)) return;
  const d = (await pide(`${N}/vendor/orders/${c.grupo.orders[0].id}?fields=id,items.id,items.quantity`, { h: belleza.h })).d.order;
  const pasos = await avanza(belleza, d.id, d.items.map((i) => ({ id: i.id, quantity: i.quantity })), await almacenDe(belleza)); ok("y la tienda lo entrega", pasos.every((e) => e < 300), pasos);
});

await bloque("18. Invitación al equipo", async () => {
  const email = `equipo-${X.toLowerCase()}@lab.example`, password = "Laboratorio-2026"; const u = `${N}/vendor/sellers/${moda.id}/members`;
  const i = await P(u, { email, role_id: "role_seller_order_management" }, moda.h); if (!ok("la tienda invita", i.s === 201, i)) return; const token = i.d.member_invite.token;
  ok("se ve como pendiente", (await pide(u + "/invites?limit=50&fields=id,email,role_id", { h: moda.h })).d.member_invites?.some((m) => m.email === email)); ok("otra tienda no la ve", (await pide(u + "/invites", { h: bodega.h })).s >= 400);
  const a = await P(N + "/auth/member/emailpass/register", { email, password }); ok("crea su acceso", a.s === 200, a);
  ok("sin el enlace no se acepta", (await P(N + "/vendor/members/invites/accept", { invite_token: "inventado" }, { authorization: `Bearer ${a.d.token}` })).s >= 400);
  const ac = await P(N + "/vendor/members/invites/accept", { invite_token: token, first_name: "Eva" }, { authorization: `Bearer ${a.d.token}` }); ok("acepta la invitación", ac.s === 200, ac);
  const l = await P(api + "/auth/member/emailpass", { email, password }); const s = await pide(N + "/vendor/sellers?limit=5", { h: { authorization: `Bearer ${l.d.token}` } }); ok("entra a su tienda", JSON.stringify(s.d).includes(moda.id), s);
  ok("no se acepta dos veces", (await P(N + "/vendor/members/invites/accept", { invite_token: token }, { authorization: `Bearer ${l.d.token}` })).s >= 400);
});

await bloque("19. Cupón válido hasta hoy", async () => {
  const hoy = new Intl.DateTimeFormat("sv-SE", { timeZone: "America/Havana" }).format(new Date()), code = "HOY" + X;
  const c = await P(N + "/vendor/agestyles/coupons", { code, kind: "percent", value: 10, ends_at: hoy, per_buyer: 1 }, moda.h); ok("se crea", c.s < 300, c);
  const o = om.find((e) => stock(e.sku).fisico - stock(e.sku).reservado > 1); const r = await compra(luis, [[o, 1]], { cupon: code }); ok("descuenta durante todo el día", r.cup?.s === 200 && r.cart?.discount_total > 0, r.cup);
});

await bloque("13. Borrador con existencias, como las prendas importadas", async () => {
  // Misma forma que AG-169: borrador de la tienda, inventario enlazado a la variante y sin oferta.
  const n = await P(N + "/vendor/agestyles/products", { title: "Prenda importada", description: "Lab", variants: [{ title: "Default" }] }, moda.h); const id = n.d.product.id; sql(`update product set status='draft' where id='${id}'; `); const tp = sql("select table_name from information_schema.columns where column_name in ('product_id','seller_id') group by table_name having count(*)=2").split("\n").find((t) => /product.*seller|seller.*product/.test(t)); if (tp) sql(`delete from ${tp} where product_id='${id}'`);
  const vid = sql(`select id from product_variant where product_id='${id}'`); const loc = await almacenDe(moda); const it = `iitem_lab_${X}`;
  sql(`insert into inventory_item (id,sku,title,requires_shipping) values ('${it}','LAB-BORR-${X}','Prenda',true); insert into inventory_level (id,inventory_item_id,location_id,stocked_quantity,reserved_quantity,incoming_quantity,raw_stocked_quantity,raw_reserved_quantity,raw_incoming_quantity) values ('ilev_lab_${X}','${it}','${loc}',4,0,0,'{"value":"4","precision":20}','{"value":"0","precision":20}','{"value":"0","precision":20}')`);
  sql(`insert into product_variant_inventory_item (id,variant_id,inventory_item_id,required_quantity) values ('pvitem_lab_${X}','${vid}','${it}',1); update product_variant set manage_inventory=true where id='${vid}'`);
  const enlace = sql("select table_name from information_schema.columns where column_name in ('inventory_item_id','seller_id') group by table_name having count(*)=2").split("\n").find((t) => !/movement|procure|purchase/.test(t)); const cols = sql(`select string_agg(column_name,',') from information_schema.columns where table_name='${enlace}'`); console.log("    tabla:", enlace, cols); sql(`insert into ${enlace} (id,seller_id,inventory_item_id) values ('lab_link_${X}','${moda.id}','${it}')`);
  const u = `${N}/vendor/agestyles/products/${id}/changes`; const lee = async () => (await pide(u, { h: moda.h })).d; ok("ve sus 4 unidades y sin precio", (await lee()).sale?.[0]?.available === 4 && (await lee()).sale[0].price === null, await lee());
  ok("no se publica sin precio", (await P(u, { publish: true }, moda.h)).s === 400); const antes = Number(sql("select count(*) from inventory_item where deleted_at is null"));
  const p = await P(u, { sale: [{ variant_id: vid, price: 15 }] }, moda.h); ok("le pone precio", p.s === 200, p); ok("no duplica el inventario", Number(sql("select count(*) from inventory_item where deleted_at is null")) === antes && (await lee()).sale[0].available === 4, await lee());
  ok("en borrador no sale en la Tienda", !JSON.stringify((await pide(`${L}/store/agestyles/catalog?region_id=${region}&q=importada&limit=20`)).d).includes(id)); const x = await P(u, { publish: true }, moda.h); ok("se publica", x.s === 200 && x.d.published, x); await espera(2);
  const o = (await pide(`${L}/store/offers?region_id=${region}&product_id=${id}&fields=%2Binventory_quantity,%2Bcalculated_price`)).d.offers?.[0]; ok("aparece con sus existencias", o?.inventory_quantity === 4 && o.calculated_price?.calculated_amount === 15, o); const c = await compra(luis, [[o, 1]]); ok("se puede comprar", !!c.grupo, c.fin?.d ?? c.error); ok("reserva en el mismo artículo", stock(`LAB-BORR-${X}`).reservado === 1, stock(`LAB-BORR-${X}`));
  ok("otra tienda no puede venderlo", (await P(u, { sale: [{ variant_id: vid, price: 1 }] }, bodega.h)).s >= 400);
});

await bloque("20. Administración: quitarla y volver a darla", async () => {
  const c = await comprador("jefa"), password = "Laboratorio-2026"; const g = (action, extra = {}) => P(A + "/admin/agestyles/people", { action, email: c.email, ...extra }, admin);
  const entra = async () => ({ authorization: `Bearer ${(await P(api + "/auth/user/emailpass", { email: c.email, password })).d.token}` }); const yo = async (h) => (await pide(A + "/admin/users/me", { h })).s;
  ok("se le da", (await g("grant_admin")).s === 200); const h = await entra(); ok("entra en administración", (await yo(h)) === 200);
  ok("se le quita", (await g("revoke_admin")).s === 200); ok("la sesión que tenía deja de servir", (await yo(h)) === 401); ok("tampoco puede leer pedidos", (await pide(A + "/admin/orders?limit=1", { h })).s === 401);
  const otra = await g("grant_admin"); ok("se le puede volver a dar", otra.s === 200, otra); ok("y entra de nuevo", (await yo(await entra())) === 200); await g("revoke_admin");
  ok("la administradora de siempre sigue dentro", (await yo(admin)) === 200);
});

await bloque("21. Producto creado por la administración de la tienda", async () => {
  const c = await comprador("encargada"); const a = await P(A + "/admin/agestyles/people", { action: "add_to_store", email: c.email, seller_id: moda.id, role_id: "role_seller_administration" }, admin); if (!ok("se une a la tienda", a.s === 200, a)) return;
  const h = { authorization: `Bearer ${(await P(api + "/auth/member/emailpass", { email: c.email, password: "Laboratorio-2026" })).d.token}`, "x-seller-id": moda.id };
  const crea = async (title) => (await P(N + "/vendor/agestyles/products", { title, description: "Lab", variants: [{ title: "Única" }] }, h)).d.product; const decide = async (id, body) => { const s = (await pide(A + "/admin/product-changes?limit=100&order=-created_at", { h: admin })).d.product_changes.find((x) => x.product_id === id); return s ? P(`${A}/admin/agestyles/product-changes/${s.id}`, body, admin) : { s: 0, d: "no está en revisión" }; };
  const p = await crea("Vestido " + X); ok("queda en revisión", p.status === "proposed", p); const dos = await Promise.all([1, 2].map(() => decide(p.id, { decision: "approve" }))); ok("se aprueba una sola vez", dos.filter((r) => r.s === 200).length === 1, dos); ok("queda publicado", sql(`select status from product where id='${p.id}'`) === "published");
  const q = await crea("Bolso " + X); const r = await decide(q.id, { decision: "reject", reason: "Faltan fotos" }); ok("se rechaza con motivo", r.s === 200 && sql(`select status from product where id='${q.id}'`) === "rejected", r);
});

await bloque("22. Invitaciones: caducada, reenviar, retirar y correo ajeno", async () => {
  const email = `inv-${X.toLowerCase()}@lab.example`, role_id = "role_seller_support"; const u = `${N}/vendor/sellers/${bodega.id}/members`, m = N + "/vendor/agestyles/member-invites/";
  const i = await P(u, { email, role_id }, bodega.h); if (!ok("invita", i.s === 201, i)) return; const rep = await P(u, { email, role_id }, bodega.h); ok("repetida: lo explica", rep.s === 400 && /reenviársela/.test(rep.d.message ?? ""), rep);
  sql(`update member_invite set expires_at=now()-interval '1 day' where email='${email}'`); const j = await P(u, { email, role_id }, bodega.h); ok("la caducada deja invitar otra vez", j.s === 201, j); const id = j.d.member_invite?.id;
  ok("otra tienda no la toca", (await pide(m + id, { method: "DELETE", h: moda.h })).s === 404); ok("el rol de almacén tampoco", (await P(m + id, {}, almacen.h)).s === 403);
  const intruso = await P(N + "/auth/member/emailpass/register", { email: "intruso-" + email, password: "Laboratorio-2026" }); const x = await P(N + "/vendor/members/invites/accept", { invite_token: j.d.member_invite?.token, first_name: "X" }, { authorization: `Bearer ${intruso.d.token}` }); ok("con otro correo no se acepta", x.s >= 400, x);
  const r = await P(m + id, {}, bodega.h); ok("se reenvía", r.s === 200, r); const nueva = sql(`select id from member_invite where email='${email}' and deleted_at is null and accepted=false`); ok("queda una sola", !!nueva && !nueva.includes("\n") && nueva !== id, nueva);
  ok("se retira", (await pide(m + nueva, { method: "DELETE", h: bodega.h })).s === 200 && !sql(`select id from member_invite where email='${email}' and deleted_at is null and accepted=false`));
});

await bloque("23. Añadir una talla de la lista a un producto", async () => {
  await P(A + "/admin/product-attributes", { name: "Talla de pullover " + X, handle: "talla-lab-" + X.toLowerCase(), type: "multi_select", is_variant_axis: true, is_filterable: true, metadata: { agestyles_codifier: "size", size_type: "pullovers" }, values: ["S", "M", "L", "XL"].map((name, rank) => ({ name, rank })) }, admin);
  let ls = (await pide(N + "/vendor/product-attributes?limit=200&fields=id,name,is_variant_axis,product_id,*values", { h: moda.h })).d.product_attributes ?? []; let l = ls.find((x) => x.is_variant_axis && !x.product_id && x.values?.length >= 3);
  if (!ok("hay una lista de tallas", !!l, ls.map((x) => x.name))) return; const [a, b, c] = l.values;
  const n = await P(N + "/vendor/agestyles/products", { title: "Short " + X, description: "Lab", attributes: [{ id: l.id, value_ids: [a.id, b.id] }], variants: [a, b].map((v) => ({ title: v.name, options: { [l.name]: v.name } })) }, moda.h); if (!ok("se crea con dos tallas", n.s === 201, n)) return;
  const u = `${N}/vendor/agestyles/products/${n.d.product.id}/changes`; const r = await P(u, { variants: { add: [{ title: c.name, options: { [l.name]: c.name } }] } }, moda.h); ok("admite una tercera", r.s === 200 && r.d.status === "applied", r);
  const vs = (await pide(`${N}/vendor/products/${n.d.product.id}?fields=id,variants.id,variants.title`, { h: moda.h })).d.product.variants; ok("tiene tres", vs.length === 3, vs);
  const fuera = await P(u, { variants: { remove: [vs.find((v) => v.title === a.name).id] } }, moda.h); const vuelve = await P(u, { variants: { add: [{ title: a.name, options: { [l.name]: a.name } }] } }, moda.h); ok("una retirada se puede reponer", fuera.s === 200 && vuelve.s === 200, { fuera, vuelve });
  const mal = await P(u, { variants: { add: [{ title: "Zeta", options: { [l.name]: "Zeta" } }] } }, moda.h); ok("una que no existe se explica", mal.s === 400 && /lista/.test(mal.d.message ?? ""), mal);
});

await bloque("24. Cupón con mínimo: bajar la cantidad después", async () => {
  const code = "MIN" + X, o = (await ofertas(moda.id)).find((e) => e.inventory_quantity >= 3); const precio = o.calculated_price.calculated_amount; await P(N + "/vendor/agestyles/coupons", { code, kind: "percent", value: 10, min_subtotal: Math.floor(precio * 2), per_buyer: 5 }, moda.h);
  let c = (await P(L + "/store/carts", { region_id: region }, luis.h)).d.cart; c = (await P(`${L}/store/carts/${c.id}/line-items?fields=%2Bitems.*`, { offer_id: o.id, quantity: 2 }, luis.h)).d.cart; await P(`${L}/store/carts/${c.id}`, { email: luis.email, shipping_address: dir, billing_address: dir }, luis.h);
  ok("se aplica con dos", (await P(L + "/store/agestyles/cart-coupon", { cart_id: c.id, code }, luis.h)).s === 200); await P(`${L}/store/carts/${c.id}/line-items/${c.items[0].id}`, { quantity: 1 }, luis.h);
  const { d: env } = await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: luis.h }); for (const lista of Object.values(env.shipping_options ?? {})) await P(`${L}/store/carts/${c.id}/shipping-methods`, { option_id: lista[0].id }, luis.h);
  const pc = (await P(L + "/store/payment-collections", { cart_id: c.id }, luis.h)).d.payment_collection; await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, luis.h);
  const f = await P(`${L}/store/carts/${c.id}/complete`, {}, luis.h); ok("con una ya no deja comprar con descuento", f.s >= 400 && /cupón/i.test(JSON.stringify(f.d)), f);
  const q = await P(L + "/store/agestyles/cart-coupon", { cart_id: c.id, recheck: true }, luis.h); ok("la app lo quita y avisa", q.s === 200, q); await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, luis.h); const z = await P(`${L}/store/carts/${c.id}/complete`, {}, luis.h); ok("y la compra termina sin él", z.s === 200 && !!z.d.order_group, z);
});

await bloque("25. Tienda suspendida con motivo", async () => {
  await P(`${A}/admin/sellers/${belleza.id}/suspend`, { reason: "Prueba de motivo" }, admin); const s = (await pide(N + "/vendor/sellers?limit=5", { h: { authorization: belleza.h.authorization } })).d; const t = (s.seller_members ?? [])[0]?.seller;
  ok("su equipo ve el estado y el motivo", t?.status === "suspended" && t.status_reason === "Prueba de motivo", t); const r = await pide(N + "/vendor/orders?limit=1", { h: belleza.h }); ok("y no puede operar", r.s === 403 && /suspended/.test(r.d.message ?? ""), r); await P(`${A}/admin/sellers/${belleza.id}/unsuspend`, {}, admin);
});

await bloque("26. Dos decisiones a la vez sobre una categoría", async () => {
  const name = "Categoria " + X; const r = await P(N + "/vendor/agestyles/category-requests", { name, reason: "Hace falta para mis productos" }, moda.h); if (!ok("la tienda la solicita", r.s < 300, r)) return; const id = r.d.category_request.id;
  const d = await Promise.all([1, 2].map(() => P(`${A}/admin/agestyles/category-requests/${id}`, { action: "approve", name, parent_id: null }, admin))); ok("se crea una sola", d.filter((x) => x.s === 200).length === 1 && sql(`select count(*) from product_category where name='${name}' and deleted_at is null`) === "1", d);
});

await bloque("27. La tienda registra que cobró en mano", async () => {
  const u = (id) => `${N}/vendor/agestyles/orders/${id}/collect`, estado = async (id, t = moda) => (await pide(`${N}/vendor/agestyles/order-payments?order_id=${id}`, { h: t.h })).d.order_payments?.[0];
  const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 3)[0]; const x = await compra(ana, [[o, 1]], { codigo: "DEMOMODA" }); if (!ok("compra con código de gestor", !!x.grupo, x.fin?.d ?? x.error)) return; await espera(6);
  const id = pedidoDe(x.grupo, moda).id; const saldo = async () => { const s = (await pide(N + "/vendor/agestyles/commissions/balance", { h: gestor.h })).d; return Number(s.balance ?? 0); }; const s0 = await saldo();
  ok("otra tienda no puede", (await P(u(id), { method: "cash" }, bodega.h)).s === 404); ok("solo lectura tampoco", (await P(u(id), { method: "cash" }, lectura.h)).s === 403); ok("pide la forma de pago", (await P(u(id), {}, moda.h)).s === 400);
  const r = await Promise.all([1, 2].map(() => P(u(id), { method: "cash" }, moda.h))); ok("doble toque: un solo cobro", r.every((a) => a.s === 200) && r.filter((a) => a.d.changed).length === 1 && sql(`select count(*) from agestyles_manual_payment where order_id='${id}'`) === "1", r);
  const e = await estado(id); ok("queda quién, cómo y cuándo", e?.status === "verified" && e.collected?.by && e.collected.method === "cash" && !!e.collected.at, e); ok("administración lo ve también", !!(await pide(`${A}/admin/agestyles/order-payments?order_id=${id}`, { h: admin })).d.order_payments?.[0]?.collected);
  await espera(8); const s1 = await saldo(); ok("el gestor recibe su comisión (8 %)", Math.abs(s1 - s0 - o.calculated_price.calculated_amount * 0.08) < 0.02, { s0, s1 }); ok("ya no se puede cancelar", (await P(`${N}/vendor/agestyles/orders/${id}/cancel`, {}, moda.h)).s === 400);
  const y = await compra(ana, [[o, 1]]); const id2 = pedidoDe(y.grupo, moda).id; await P(`${L}/store/orders/${id2}/manual-payments`, { amount: 1, currency_code: "usd", method: "cash", reference: "A cuenta" }, ana.h); const q = await P(u(id2), { method: "cash" }, moda.h); ok("con un comprobante parcial del comprador lo explica", q.s === 400 && /otro importe/.test(q.d.message ?? ""), q);
  const z = await compra(ana, [[o, 1]]); const id3 = pedidoDe(z.grupo, moda).id; ok("se cancela uno sin cobrar", (await P(`${N}/vendor/agestyles/orders/${id3}/cancel`, {}, moda.h)).s === 200); ok("y uno cancelado no se cobra", (await P(u(id3), { method: "cash" }, moda.h)).s === 400);
});

await bloque("28. Recoger sin escribir una dirección", async () => {
  const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 1)[0]; let c = (await P(L + "/store/carts", { region_id: region }, ana.h)).d.cart; await P(`${L}/store/carts/${c.id}/line-items`, { offer_id: o.id, quantity: 1 }, ana.h);
  const antes = (await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: ana.h })).d; const lista = antes.shipping_options?.[moda.id] ?? []; ok("antes de la dirección ya se sabe si hay recogida", lista.some((x) => /recogida/i.test(x.name) && typeof x.amount === "number"), antes);
  const a = { first_name: "Ana", last_name: "Prueba", address_1: "Recogida en la tienda", city: "La Habana", province: "La Habana", country_code: "cu", phone: "51234567", metadata: { location: null } }; ok("acepta los datos de quien recoge", (await P(`${L}/store/carts/${c.id}`, { email: ana.email, shipping_address: a, billing_address: a }, ana.h)).s === 200);
  const r = (await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: ana.h })).d.shipping_options[moda.id].find((x) => /recogida/i.test(x.name)); await P(`${L}/store/carts/${c.id}/shipping-methods`, { option_id: r?.id }, ana.h);
  const pc = (await P(L + "/store/payment-collections", { cart_id: c.id }, ana.h)).d.payment_collection; await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, ana.h); const f = await P(`${L}/store/carts/${c.id}/complete`, {}, ana.h); ok("la compra termina", !!f.d.order_group, f);
});

await bloque("29. La tienda pone su precio de domicilio", async () => {
  const u = N + "/vendor/agestyles/home-delivery"; const lee = async () => (await pide(u, { h: belleza.h })).d; await contacto(belleza);
  const o = (await ofertas(belleza.id)).find((x) => x.inventory_quantity >= 3); const c = (await P(L + "/store/carts", { region_id: region }, ana.h)).d.cart; await P(`${L}/store/carts/${c.id}/line-items`, { offer_id: o.id, quantity: 1 }, ana.h); await P(`${L}/store/carts/${c.id}`, { email: ana.email, shipping_address: dir, billing_address: dir }, ana.h);
  const ve = async () => ((await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: ana.h })).d.shipping_options?.[belleza.id] ?? []).filter((x) => /domicilio/i.test(x.name)).map((x) => x.amount);
  const loc = await almacenDe(belleza); const tabla = sql("select table_name from information_schema.columns where column_name='shipping_option_id' and table_name like '%seller%' limit 1"); console.log("    empieza:", await lee(), "almacén", loc);
  // Como una tienda nueva: sin ninguna opción de domicilio.
  sql(`update shipping_option set deleted_at=now() where name='Entrega a domicilio' and id in (select shipping_option_id from "${tabla}" where seller_id='${belleza.id}')`);
  ok("sin precio no se ofrece", (await lee()).offered === false && (await ve()).length === 0, [await lee(), await ve()]);
  ok("no deja ofrecerlo sin precio", (await P(u, { offered: true }, belleza.h)).s === 400); ok("solo lectura no puede", (await P(u, { offered: true, price: 1 }, lectura.h)).s === 403);
  const r = await Promise.all([1, 2].map(() => P(u, { offered: true, price: 3 }, belleza.h))); ok("doble toque: se crea una sola", r.every((x) => x.s === 200) && JSON.stringify(await ve()) === "[3]", [r, await ve()]);
  ok("cambia el precio", (await P(u, { offered: true, price: 4.5 }, belleza.h)).d.price === 4.5 && JSON.stringify(await ve()) === "[4.5]", await ve());
  const x = await compra(ana, [[o, 1]]); ok("el comprador paga ese envío", !!x.grupo && x.cart.shipping_total === 4.5, x.cart?.shipping_total ?? x.error);
  const q = await P(u, { offered: false }, belleza.h); ok("deja de ofrecerlo", q.s === 200 && q.d.decided && (await ve()).length === 0, [q, await ve()]); ok("la información de la tienda lo refleja", (await pide(N + "/vendor/agestyles/store-info", { h: belleza.h })).d.info.fulfillment.delivery === false);
  ok("vuelve a ofrecerlo gratis", (await P(u, { offered: true, price: 0 }, belleza.h)).s === 200 && JSON.stringify(await ve()) === "[0]", await ve()); ok("la recogida no se toca", ((await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: ana.h })).d.shipping_options[belleza.id]).some((y) => /recogida/i.test(y.name)));
});

await bloque("30. WhatsApp o teléfono para vender", async () => {
  sql(`update seller set metadata = coalesce(metadata,'{}'::jsonb) - 'agestyles_info' - 'whatsapp_phone' where id='${bodega.id}'`);
  const n = await P(N + "/vendor/agestyles/products", { title: "Galletas " + X, description: "Lab", variants: [{ title: "Única" }] }, bodega.h); if (!ok("puede crear el producto", n.s === 201, n)) return; const id = n.d.product.id, u = `${N}/vendor/agestyles/products/${id}/changes`; const v = (await pide(`${N}/vendor/products/${id}?fields=id,variants.id`, { h: bodega.h })).d.product.variants[0].id;
  const r = await P(u, { sale: [{ variant_id: v, price: 5, stock: 2 }] }, bodega.h); ok("sin contacto no se pone a la venta y lo explica", r.s === 400 && /WhatsApp/.test(r.d.message ?? "") && sql(`select count(*) from offer where product_id='${id}'`) === "0", r);
  const [pid, vid, precio] = sql(`select product_id, variant_id, 1 from offer where seller_id='${bodega.id}' and deleted_at is null and sku='${vb.sku}'`).split("|"); const w = await P(`${N}/vendor/agestyles/products/${pid}/changes`, { sale: [{ variant_id: vid, price: 6.25 }] }, bodega.h); ok("lo que ya vendía sigue y puede cambiar de precio", w.s === 200, [w, precio]);
  ok("y se puede comprar", !!(await compra(ana, [[vb, 1]])).grupo); ok("añade su WhatsApp", (await contacto(bodega)).s === 200); const z = await P(u, { sale: [{ variant_id: v, price: 5, stock: 2 }] }, bodega.h); ok("ya puede vender", z.s === 200, z);
  const q = await contacto(bodega, null); ok("con ventas no puede quedarse sin contacto", q.s === 400 && /Deja al menos/.test(q.d.message ?? ""), q);
});

await bloque("31. Comisión sobre lo pagado con cupón", async () => {
  const code = "COMI" + X; await P(N + "/vendor/agestyles/coupons", { code, kind: "percent", value: 25, per_buyer: 5 }, moda.h); const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 3)[0];
  const x = await compra(ana, [[o, 2]], { codigo: "DEMOMODA", cupon: code }); if (!ok("compra con cupón y gestor", !!x.grupo && x.cart.discount_total > 0, x.fin?.d ?? x.error)) return; await espera(6);
  const id = pedidoDe(x.grupo, moda).id; const saldo = async () => Number((await pide(N + "/vendor/agestyles/commissions/balance", { h: gestor.h })).d.balance ?? 0); const s0 = await saldo(); await P(`${N}/vendor/agestyles/orders/${id}/collect`, { method: "cash" }, moda.h); await espera(8); const s1 = await saldo();
  const pagado = 2 * o.calculated_price.calculated_amount * 0.75; ok("cobra el 8 % de lo pagado", Math.abs(s1 - s0 - pagado * 0.08) < 0.02, { s0, s1, pagado }); ok("la venta guarda el total pagado", Math.abs(Number(sql(`select total from agestyles_agent_sale where order_id='${id}'`)) - pagado) < 0.02, sql(`select total, lines from agestyles_agent_sale where order_id='${id}'`));
});

await bloque("32. Borrar la cuenta", async () => {
  const u = L + "/store/agestyles/account/delete", password = "Laboratorio-2026"; const c = await comprador("olvido"); const cid = sql(`select id from customer where email='${c.email}'`);
  await P(L + "/store/customers/me/addresses", { ...dir }, c.h); const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 3)[0]; const x = await compra(c, [[o, 1]]), y = await compra(c, [[o, 1]]); if (!ok("compra dos veces", !!x.grupo && !!y.grupo, x.error ?? y.error)) return; const abierto = pedidoDe(x.grupo, moda).id, cerrado = pedidoDe(y.grupo, moda).id; await P(`${N}/vendor/agestyles/orders/${cerrado}/cancel`, {}, moda.h);
  ok("sin sesión no", (await P(u, { password })).s === 401); const mal = await P(u, { password: "no-es-esta" }, c.h); ok("con otra contraseña tampoco", mal.s === 400 && /contraseña/.test(mal.d.message ?? ""), mal);
  const otra = { authorization: `Bearer ${(await P(api + "/auth/customer/emailpass", { email: c.email, password })).d.token}` };
  const r = await P(u, { password }, c.h); if (!ok("se borra", r.s === 200, r)) return; ok("la sesión del otro móvil se cierra", (await pide(L + "/store/customers/me", { h: otra })).s === 401); ok("ya no se puede entrar", (await P(api + "/auth/customer/emailpass", { email: c.email, password })).s === 401);
  const pedido = async (id) => (await pide(`${N}/vendor/orders/${id}?fields=id,email,total,items.quantity,shipping_address.first_name,shipping_address.phone,shipping_address.city`, { h: moda.h })).d.order; const a = await pedido(abierto), z = await pedido(cerrado);
  ok("el pedido en camino conserva la entrega", a?.shipping_address?.phone === dir.phone && a.email === c.email, a); ok("el cerrado queda sin nombre pero con su importe", !!z && !z.email && !z.shipping_address?.phone && !z.shipping_address?.first_name && z.shipping_address?.city === dir.city && z.total > 0, z);
  const det = (await pide(`${N}/vendor/orders/${abierto}?fields=id,items.id,items.quantity`, { h: moda.h })).d.order; const pasos = await avanza(moda, abierto, det.items.map((i) => ({ id: i.id, quantity: i.quantity })), await almacenDe(moda)); ok("la tienda lo entrega igual", pasos.every((e) => e < 300), pasos);
  ok("administración sigue abriendo usuarios y pedidos", (await pide(A + "/admin/agestyles/people", { h: admin })).s === 200 && (await pide(A + "/admin/orders?limit=5", { h: admin })).s === 200); ok("no queda ninguna dirección ni aviso", sql(`select (select count(*) from customer_address where customer_id='${cid}')+(select count(*) from agestyles_device_token where actor_id='${cid}')`) === "0");
  const re = await P(api + "/auth/customer/emailpass/register", { email: c.email, password }); const nuevo = await P(L + "/store/customers", { email: c.email, first_name: "Otra", last_name: "Vez" }, { authorization: `Bearer ${re.d.token}` }); ok("puede registrarse de nuevo con el mismo correo", re.s === 200 && nuevo.s === 200 && nuevo.d.customer?.id !== cid, [re, nuevo]);
});

console.log(`\n${bien} bien, ${malos.length} mal`); for (const m of malos) console.log(" ✖", m);
