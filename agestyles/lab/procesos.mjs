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
  await P(N + "/vendor/agestyles/restock-alerts", { product_id: i.product_id, enabled: true }, t.h);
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

// AG-223 «Trae tu catálogo». Va dentro de procesos.mjs: usa pide, P, ok, sql, moda, bodega, gestor, lectura, admin, N, A, KEY y X.
await bloque("33. Trae tu catálogo", async () => {
  const V = `${N}/vendor/agestyles/catalog-requests`, D = `${A}/admin/agestyles/catalog-requests`;
  const sube = async (t, id, nombre, bytes) => { const r = await fetch(`${V}/${id}/files?name=${encodeURIComponent(nombre)}`, { method: "POST", headers: { "x-publishable-api-key": KEY, ...t.h, "content-type": "application/octet-stream" }, body: bytes }); return { s: r.status, d: await r.json().catch(() => null) }; };
  const baja = (url, h) => fetch(url, { headers: { "x-publishable-api-key": KEY, ...h } });
  const avisos = (codigo) => Number(sql(`select count(*) from agestyles_notification where event_code='${codigo}'`));
  const hasta = async (f) => { for (let i = 0; i < 20; i++) { if (await f()) return true; await espera(1); } return false; };
  const csv = Buffer.from(`sku;nombre;precio;existencias\nCAT-${X}-1;Camisa ${X};12,50;4\n;Gorra ${X};;\n`);
  const pdf = Buffer.concat([Buffer.from("%PDF-1.7\n"), Buffer.alloc(9 * 1024 * 1024, 65)]);
  sql(`update agestyles_catalog_request set status='canceled', closed_at=now() where seller_id in ('${moda.id}','${bodega.id}') and status in ('draft','received','preparing','needs_info')`);
  const base = { currency: "usd", note: "Sin los agotados", links: ["instagram.com/moda", "https://moda.example/catalogo"] };

  ok("sin sesión no se puede pedir", (await P(V, base)).s === 401);
  ok("un gestor no puede pedirlo ni verlo", (await P(V, base, gestor.h)).s === 403 && (await pide(V, { h: gestor.h })).s === 403);
  ok("solo lectura tampoco, ni en otra tienda", (await P(V, base, lectura.h)).s === 403 && (await P(V, base, { ...lectura.h, "x-seller-id": moda.id })).s >= 400);
  ok("un enlace javascript se rechaza", (await P(V, { ...base, links: ["javascript:alert(1)"] }, moda.h)).s === 400);

  const dos = await Promise.all([P(V, base, moda.h), P(V, base, moda.h)]); const id = dos[0].d.catalog_request?.id;
  if (!ok("doble toque al crear: una sola solicitud", dos.every((r) => r.s === 200) && id === dos[1].d.catalog_request.id, dos)) return;
  ok("no se envía vacía si no hay enlaces ni archivos", (await P(V, { ...base, links: [] }, moda.h)).s === 200 && (await P(`${V}/${id}/send`, {}, moda.h)).s === 400);
  await P(V, base, moda.h);
  const f1 = await Promise.all([sube(moda, id, "lista.csv", csv), sube(moda, id, "lista.csv", csv)]);
  ok("doble toque al subir: un solo archivo", f1.every((r) => r.s === 201) && f1[0].d.file.id === f1[1].d.file.id, f1);
  const f2 = await sube(moda, id, "catálogo.pdf", pdf); ok("sube un PDF de 9 MB", f2.s === 201 && f2.d.file.name === "catálogo.pdf", f2);
  ok("un programa disfrazado de PDF se rechaza", (await sube(moda, id, "virus.pdf", Buffer.from("MZ\0\0\0programa"))).s === 400);
  ok("otra tienda no puede subir ni leer", (await sube(bodega, id, "x.csv", csv)).s === 404 && (await baja(`${V}/${id}/files/${f1[0].d.file.id}`, bodega.h)).status === 404);
  ok("administración no ve lo que no se ha enviado", (await pide(`${D}/${id}`, { h: admin })).s === 404 && (await baja(`${D}/${id}/files/${f1[0].d.file.id}`, admin)).status === 404);

  const antes = avisos("admin_catalog_request"); const admins = Number(sql(`select count(*) from "user" where deleted_at is null`));
  const env = await Promise.all([P(`${V}/${id}/send`, {}, moda.h), P(`${V}/${id}/send`, {}, moda.h)]); ok("se envía, también con doble toque", env.every((r) => r.s === 200), env);
  ok("administración recibe un solo aviso", await hasta(() => avisos("admin_catalog_request") === antes + admins), avisos("admin_catalog_request") - antes);
  ok("no se puede abrir otra a la vez", (await P(V, base, moda.h)).s === 400);
  ok("lo enviado ya no se quita", (await pide(`${V}/${id}/files/${f1[0].d.file.id}`, { method: "DELETE", h: moda.h })).s === 400);

  const lista = await pide(D, { h: admin }); const fila = lista.d.catalog_requests?.find((r) => r.id === id);
  ok("aparece en la lista con sus cantidades y sin contenido", fila?.files === 2 && fila.links === 2 && fila.store && JSON.stringify(lista.d).length < 50_000, lista);
  ok("el resumen cuenta los pendientes", (await pide(`${A}/admin/agestyles/overview?days=30`, { h: admin })).d.pending_catalogs === lista.d.waiting && lista.d.waiting >= 1);
  const b = await baja(`${D}/${id}/files/${f2.d.file.id}`, admin); const cuerpo = Buffer.from(await b.arrayBuffer());
  ok("la descarga es idéntica", b.status === 200 && cuerpo.equals(pdf), b.status);
  ok("y es privada: adjunto, nosniff y no-store", /^attachment/.test(b.headers.get("content-disposition") ?? "") && b.headers.get("x-content-type-options") === "nosniff" && /no-store/.test(b.headers.get("cache-control") ?? ""), [...b.headers]);
  ok("la tienda descarga lo suyo; un gestor o alguien sin sesión, no", (await baja(`${V}/${id}/files/${f1[0].d.file.id}`, moda.h)).status === 200 && (await baja(`${V}/${id}/files/${f1[0].d.file.id}`, gestor.h)).status === 403 && (await baja(`${D}/${id}/files/${f1[0].d.file.id}`, {})).status === 401);
  ok("una tienda no entra en las rutas de administración", (await pide(D, { h: moda.h })).s === 401);

  ok("pedir información exige decir cuál", (await P(`${D}/${id}`, { status: "needs_info" }, admin)).s === 400);
  const av = avisos("seller_catalog_request_updated"); const marca = `lab-${X}-pregunta`;
  const q = await Promise.all([1, 2].map(() => P(`${D}/${id}`, { status: "needs_info", message: "¿Qué tallas hay?", request_id: marca }, admin)));
  ok("falta información, con doble toque", q.every((r) => r.s === 200), q); ok("la tienda recibe el aviso", await hasta(() => avisos("seller_catalog_request_updated") > av));
  const m = await Promise.all([1, 2].map(() => P(`${V}/${id}/reply`, { message: "S, M y L", request_id: `lab-${X}-respuesta` }, moda.h))); ok("la tienda responde", m.every((r) => r.s === 200), m);
  const mia = (await pide(V, { h: moda.h })).d.catalog_requests?.find((r) => r.id === id); ok("vuelve a preparación y no se repite ningún mensaje", mia?.status === "preparing" && mia.messages.length === 2, mia);
  ok("otra tienda no puede responder ni cancelar", (await P(`${V}/${id}/reply`, { message: "x" }, bodega.h)).s === 404 && (await P(`${V}/${id}/cancel`, {}, bodega.h)).s === 404);

  const row = (r) => ({ sku: "", title: "", description: "", variant: "", price: null, stock: null, ...r });
  const filas = { currency: "usd", rows: [row({ sku: `CAT-${X}-1`, title: `Camisa ${X}`, price: 12.5, stock: 4 }), row({ title: `Gorra ${X}` })] };
  const prep = await Promise.all([P(`${D}/${id}/products`, filas, admin), P(`${D}/${id}/products`, filas, admin)]);
  const estados = prep.flatMap((r) => r.d.results?.map((x) => x.status) ?? [r.d]).sort().join();
  ok("doble toque al preparar: dos creados y dos que ya estaban", estados === "created,created,exists,exists", prep);
  const creados = sql(`select title||'|'||status from product where title in ('Camisa ${X}','Gorra ${X}') and deleted_at is null order by title`); ok("son borradores, uno de cada", creados === `Camisa ${X}|draft\nGorra ${X}|draft`, creados);
  const s = stock(`CAT-${X}-1`); ok("con sus existencias", s.fisico === 4, s);
  const pid = sql(`select id from product where title='Camisa ${X}' and deleted_at is null`); const ficha = await pide(`${N}/vendor/agestyles/products/${pid}/changes`, { h: moda.h }); ok("la tienda ve el precio y las existencias en su ficha", ficha.d.sale?.[0]?.price === 12.5 && ficha.d.sale[0].available === 4, ficha);
  ok("el comprador aún no lo ve", !(await pide(`${L}/store/products?q=${encodeURIComponent(`Camisa ${X}`)}&fields=id,title`)).d.products?.some((p) => p.id === pid));
  await contacto(moda); const pub = await P(`${N}/vendor/agestyles/products/${pid}/changes`, { publish: true }, moda.h); ok("el titular lo publica", pub.s === 200 && pub.d.published, pub);
  ok("una tienda no puede usar la ruta de preparar", (await P(`${D}/${id}/products`, filas, moda.h)).s === 401);

  // Mismo SKU en otra tienda, precios en CUP y límite del plan.
  const otra = (await P(V, { currency: "cup", links: ["bodega.example"] }, bodega.h)).d.catalog_request.id; await P(`${V}/${otra}/send`, {}, bodega.h);
  const tasa = (await pide(`${D}/${otra}`, { h: admin })).d.cup_per_usd;
  const cup = await P(`${D}/${otra}/products`, { currency: "cup", rows: [row({ sku: `CAT-${X}-1`, title: `Vaso ${X}`, price: 900, stock: 1 })] }, admin);
  if (tasa) { ok("el SKU de otra tienda no choca", cup.d.results?.[0]?.status === "created" && cup.d.results[0].sku !== `CAT-${X}-1`, cup);
    const v = sql(`select id from product where title='Vaso ${X}' and deleted_at is null`); const precio = (await pide(`${N}/vendor/agestyles/products/${v}/changes`, { h: bodega.h })).d.sale?.[0]?.price; ok("CUP pasa a USD con la tasa de la tienda", Math.abs(precio - 900 / tasa) < 0.011, { precio, tasa });
  } else ok("sin tasa, los precios en CUP se rechazan", cup.s === 400, cup);
  const planes = sql(`select coalesce(metadata->>'agestyles_plan','') from seller where id='${bodega.id}'`);
  sql(`update store set metadata = jsonb_set(coalesce(metadata,'{}'), '{agestyles_plans}', coalesce(metadata->'agestyles_plans','[]') || '[{"id":"lab-cero","name":"Lab cero","description":"","price_usd":0,"modules":[],"limits":{"products":0}}]')`);
  sql(`update seller set metadata = coalesce(metadata,'{}') || '{"agestyles_plan":{"plan_id":"lab-cero"}}' where id='${bodega.id}'`);
  const lleno = await P(`${D}/${otra}/products`, { currency: "usd", rows: [row({ title: `No cabe ${X}`, price: 1 })] }, admin); ok("con el plan lleno avisa y no crea", lleno.s === 200 && lleno.d.results?.[0]?.status === "limit" && lleno.d.products_left === 0, lleno);
  sql(planes ? `update seller set metadata = jsonb_set(metadata,'{agestyles_plan}','${planes}') where id='${bodega.id}'` : `update seller set metadata = metadata - 'agestyles_plan' where id='${bodega.id}'`);

  ok("la tienda puede cancelar, y repetirlo no falla", (await P(`${V}/${otra}/cancel`, {}, bodega.h)).s === 200 && (await P(`${V}/${otra}/cancel`, {}, bodega.h)).s === 200);
  ok("lista: se cierra", (await P(`${D}/${id}`, { status: "ready", message: "Revisa los borradores" }, admin)).s === 200);
  ok("cerrada no admite respuestas, archivos ni productos", (await P(`${V}/${id}/reply`, { message: "x" }, moda.h)).s === 400 && (await sube(moda, id, "b.csv", Buffer.from("a;b"))).s === 400 && (await P(`${D}/${id}/products`, filas, admin)).s === 400);
  ok("y la tienda puede abrir otra", (await P(V, base, moda.h)).s === 200);
});

await bloque("34. Opiniones con pedido entregado", async () => {
  const R = L + "/store/agestyles/reviews", V = N + "/vendor/agestyles/reviews", G = A + "/admin/agestyles/reviews";
  const eva = await comprador("eva"), o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 3)[0];
  if (!ok("hay un producto con existencias", !!o)) return;
  const x = await compra(eva, [[o, 2]]); if (!ok("compra", !!x.grupo, x.error ?? x.fin?.d)) return;
  const id = pedidoDe(x.grupo, moda).id, prod = o.product_id, evaId = sql(`select id from customer where email='${eva.email}'`);
  const sobre = (extra = {}) => ({ order_id: id, reference: "product", reference_id: prod, rating: 4, comment: "Buena tela", ...extra });
  const publica = async (q = `product_id=${prod}`) => (await pide(`${R}?${q}&limit=50`)).d;
  const cuantas = () => Number(sql(`select count(*) from order_order_review_review where order_id='${id}' and deleted_at is null`));
  const avisos = (quien, codigo) => Number(sql(`select count(*) from agestyles_notification where recipient_id='${quien}' and event_code='${codigo}'`));
  const antes = (await publica()).count;

  const sin = await P(R, sobre(), eva.h); ok("sin entregar no se puede opinar y lo explica", sin.s === 400 && /entregado/.test(sin.d.message ?? ""), sin);
  // En dos envíos: con el primero todavía no hay invitación.
  const u = `${N}/vendor/agestyles/orders/${id}/fulfillments`, loc = await almacenDe(moda), linea = (await pide(`${N}/vendor/orders/${id}?fields=id,items.id`, { h: moda.h })).d.order.items[0].id;
  const envio = async () => { const f = (await P(u, { action: "start", location_id: loc, items: [{ id: linea, quantity: 1 }] }, moda.h)).d.fulfillment?.id; const pasos = []; for (const action of ["ready", "dispatch", "deliver"]) pasos.push((await P(u, { action, fulfillment_id: f }, moda.h)).s); return pasos.every((s) => s === 200); };
  const invitaciones = () => Number(sql(`select count(*) from agestyles_notification where recipient_id='${evaId}' and event_code='order_delivered' and body like '%opinión%'`));
  ok("se entrega la mitad", await envio()); await espera(5); ok("con la mitad no se invita ni se puede opinar", invitaciones() === 0 && (await P(R, sobre(), eva.h)).s === 400);
  ok("se entrega el resto", await envio()); await espera(6); ok("una sola invitación a opinar", invitaciones() === 1, invitaciones());

  const ver = await pide(`${R}/orders/${id}`, { h: eva.h }); ok("el pedido ofrece el producto y la tienda, y dice cómo se firma", ver.d.delivered && ver.d.targets?.length === 2 && ver.d.signature === "Eva P.", ver);
  ok("sin sesión no", (await P(R, sobre())).s === 401 && (await pide(`${R}/orders/${id}`)).s === 401);
  ok("otro comprador no ve el pedido ni opina", (await pide(`${R}/orders/${id}`, { h: luis.h })).s === 404 && (await P(R, sobre(), luis.h)).s === 404);
  ok("ni sobre algo que no está en el pedido", (await P(R, sobre({ reference: "seller", reference_id: bodega.id }), eva.h)).s === 404);
  ok("la nota va de 1 a 5", (await P(R, sobre({ rating: 6 }), eva.h)).s === 400 && (await P(R, sobre({ rating: 4.5 }), eva.h)).s === 400);
  ok("las rutas de Mercur están cerradas", (await P(L + "/store/reviews", sobre(), eva.h)).s === 404 && (await pide(N + "/vendor/reviews", { h: moda.h })).s === 404 && (await pide(A + "/admin/reviews", { h: admin })).s === 404);

  const doble = await Promise.all([1, 2].map(() => P(R, sobre(), eva.h))); ok("doble toque: una sola opinión", doble.every((r) => r.s === 200) && cuantas() === 1, [doble, cuantas()]);
  const rev = doble[0].d.review?.id; if (!ok("devuelve la opinión", !!rev, doble[0])) return;
  ok("también opina de la tienda", (await P(R, { order_id: id, reference: "seller", reference_id: moda.id, rating: 5 }, eva.h)).s === 200 && cuantas() === 2);
  let p = await publica(); const mia = () => p.reviews.find((r) => r.id === rev);
  ok("se publica firmada con nombre e inicial, sin nada más", mia()?.author === "Eva P." && p.count === antes + 1 && !JSON.stringify(p).includes(eva.email) && !JSON.stringify(p).includes("Prueba") && !JSON.stringify(p).includes(id), p);
  ok("la tienda tiene su media", (await publica(`seller_id=${moda.id}`)).summary?.count >= 1);
  await espera(2); const jefe = sql(`select recipient_id from agestyles_notification where event_code='seller_review_received' and seller_id='${moda.id}' order by created_at desc limit 1`); ok("la tienda recibe un aviso por opinión", !!jefe && Number(sql(`select count(*) from agestyles_notification where event_code='seller_review_received' and recipient_id='${jefe}' and dedupe_key like '%${rev}%'`)) === 1);
  ok("la cambia y sale como «Comprador»", (await P(R, sobre({ rating: 2, comment: "Encogió", anonymous: true }), eva.h)).s === 200 && (p = await publica(), mia()?.author === "Comprador" && mia().rating === 2 && mia().edited), mia());

  const lista = await pide(V, { h: moda.h }); ok("la tienda la ve entre las pendientes, sin el pedido", lista.s === 200 && lista.d.can_edit && lista.d.to_answer >= 2 && !lista.d.reviews[0].reply && !JSON.stringify(lista.d).includes(id), lista);
  ok("otra tienda no la ve ni la responde", !JSON.stringify((await pide(V, { h: bodega.h })).d).includes(rev) && (await P(`${V}/${rev}/reply`, { reply: "Hola" }, bodega.h)).s === 404 && (await P(`${V}/${rev}/report`, { reason: "Spam" }, bodega.h)).s === 404);
  const lee = await pide(V, { h: lectura.h }); ok("solo lectura las ve, pero no responde ni denuncia", lee.s === 200 && lee.d.can_edit === false && (await P(`${V}/${rev}/reply`, { reply: "Hola" }, lectura.h)).s === 403 && (await P(`${V}/${rev}/report`, { reason: "Spam" }, lectura.h)).s === 403, lee);
  ok("el almacén no entra", (await pide(V, { h: almacen.h })).s === 403); ok("sin sesión tampoco", (await pide(V)).s === 401 && (await pide(G)).s === 401);
  const resp = await Promise.all([1, 2].map(() => P(`${V}/${rev}/reply`, { reply: "Lo sentimos" }, moda.h))); ok("doble toque al responder", resp.every((r) => r.s === 200), resp);
  ok("corrige su respuesta", (await P(`${V}/${rev}/reply`, { reply: "Escríbenos y lo cambiamos" }, moda.h)).s === 200 && (p = await publica(), mia()?.reply === "Escríbenos y lo cambiamos"), mia());
  ok("el comprador recibe un solo aviso", avisos(evaId, "review_replied") === 1, avisos(evaId, "review_replied"));

  ok("la tienda no puede ocultar", (await P(`${G}/${rev}`, { action: "hide", reason: "No me gusta" }, moda.h)).s === 401);
  ok("denuncia, y sigue a la vista", (await P(`${V}/${rev}/report`, { reason: "No es cierto" }, moda.h)).d.review?.reported === true && (p = await publica(), !!mia()));
  const cola = await pide(G, { h: admin }); ok("administración la ve la primera", cola.d.reviews?.[0]?.reported === true && JSON.stringify((await pide(G + "?filter=reported", { h: admin })).d).includes(rev), cola);
  ok("ocultar pide un motivo", (await P(`${G}/${rev}`, { action: "hide" }, admin)).s === 400);
  const media = (await publica()).summary; ok("se oculta y deja de contar", (await P(`${G}/${rev}`, { action: "hide", reason: "Insultos" }, admin)).s === 200 && (p = await publica(), !mia() && p.count === antes), [media, p]);
  ok("el comprador lee el motivo", (await pide(`${R}/orders/${id}`, { h: eva.h })).d.targets.find((t) => t.id === prod)?.review?.hidden_reason === "Insultos");
  ok("reescribirla no la devuelve", (await P(R, sobre({ rating: 3 }), eva.h)).s === 200 && (p = await publica(), !mia()));
  ok("administración la vuelve a mostrar", (await P(`${G}/${rev}`, { action: "show", reason: "Ya no insulta" }, admin)).s === 200 && (p = await publica(), !!mia()));

  await espera(62); const cat = async () => (await pide(`${L}/store/agestyles/catalog?region_id=${region}&seller_id=${moda.id}&limit=48`)).d.products ?? []; const cartas = await cat(), carta = cartas.find((c) => c.id === prod);
  ok("la tarjeta del catálogo trae la media", carta?.rating?.count === p.summary.count && carta.rating.average === p.summary.average, [carta?.rating, p.summary]); ok("sin opiniones la tarjeta no trae nada", cartas.filter((c) => c.rating).every((c) => c.rating.count > 0) && cartas.some((c) => !("rating" in c)));
  sql(`update review set created_at = now() - interval '31 days' where id='${rev}'`); const tarde = await P(R, sobre({ rating: 1 }), eva.h); ok("pasados 30 días ya no se cambia", tarde.s === 400 && /30 días/.test(tarde.d.message ?? ""), tarde);
  const deTienda = sql(`select r.id from review r join order_order_review_review l on l.review_id=r.id where l.order_id='${id}' and r.reference='seller'`); ok("la de la tienda iba firmada", (await publica(`seller_id=${moda.id}`)).reviews.find((r) => r.id === deTienda)?.author === "Eva P.");
  ok("borra su cuenta", (await P(L + "/store/agestyles/account/delete", { password: "Laboratorio-2026" }, eva.h)).s === 200); ok("la opinión se queda como «Comprador»", (await publica(`seller_id=${moda.id}`)).reviews.find((r) => r.id === deTienda)?.author === "Comprador" && sql(`select anonymous from agestyles_review_detail where review_id='${deTienda}'`) === "t");
  ok("con la cuenta borrada ya no se opina", (await P(R, sobre(), eva.h)).s === 401);
});

await bloque("35. Rebaja con fechas y precio por cantidad", async () => {
  await contacto(moda); const dia = (n) => new Intl.DateTimeFormat("sv-SE", { timeZone: "America/Havana" }).format(new Date(Date.now() + n * 864e5)); const c2 = (n) => Math.round(n * 100) / 100; const cerca = (a, b) => Math.abs(Number(a) - b) < 0.005;
  const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 8 && x.calculated_price)[0]; if (!ok("hay una oferta con existencias", !!o)) return;
  const pid = o.product_id, vid = o.variant_id, p = Number(o.calculated_price.calculated_amount), u = `${N}/vendor/agestyles/products/${pid}/discounts`; const uno = { variant_ids: [vid] }; const rebaja = { action: "sale", ...uno, percent: 20, ends_on: dia(3) }; const r = c2(p * 0.8), t = c2(p * 0.6);
  const oferta = async () => (await ofertas(moda.id)).find((x) => x.id === o.id).calculated_price; const listas = () => Number(sql(`select count(distinct l.id) from price_list l join price x on x.price_list_id=l.id and x.deleted_at is null join price_rule g on g.price_id=x.id and g.deleted_at is null where l.deleted_at is null and l.ends_at>now() and g.attribute='offer_id' and g.value='${o.id}'`));
  const tarjeta = async () => (await pide(`${L}/store/agestyles/catalog?region_id=${region}&seller_id=${moda.id}&limit=48`)).d.products?.find((x) => x.id === pid); const publico = async () => (await pide(`${L}/store/agestyles/offer-discounts?product_id=${pid}`)).d.discounts?.find((x) => x.offer_id === o.id);
  await tarjeta(); // deja el catálogo en caché antes de cambiar nada
  // Permisos y validaciones
  ok("sin sesión no", (await P(u, rebaja)).s === 401); ok("solo lectura no", (await P(u, rebaja, lectura.h)).s === 403); ok("otra tienda no", (await P(u, rebaja, bodega.h)).s >= 400); ok("y nada ha cambiado", listas() === 0 && cerca((await oferta()).calculated_amount, p));
  for (const [nombre, mal] of [["sin fecha de fin", { ends_on: undefined }], ["más de 90 días", { ends_on: dia(95) }], ["fecha pasada", { ends_on: dia(-1) }], ["más cara que la normal", { percent: undefined, amount: p + 1 }], ["porcentaje imposible", { percent: 100 }]]) { const x = await P(u, { ...rebaja, ...mal }, moda.h); ok(`rechaza: ${nombre}`, x.s === 400 && !!x.d.message, x); }
  // Doble toque
  const dos = await Promise.all([1, 2].map(() => P(u, rebaja, moda.h))); ok("doble toque: una sola rebaja", dos.every((x) => x.s === 200) && listas() === 1, [dos, listas()]);
  const q = await oferta(); ok("la oferta cuesta un 20 % menos", cerca(q.calculated_amount, r) && cerca(q.original_amount, p), q); const k = await tarjeta(); ok("el catálogo lo enseña al momento, con el precio de antes", k?.on_sale === true && (!k.sale || k.sale.before > k.price), k); ok("y tiene filtro de rebajas", (await pide(`${L}/store/agestyles/catalog?region_id=${region}&on_sale=1&limit=48`)).d.products?.some((x) => x.id === pid));
  const pu = await publico(); ok("el público ve el precio normal real y la fecha", cerca(pu?.sale?.before, p) && cerca(pu.sale.amount, r) && !!pu.sale.ends_at, pu); ok("Productos lo señala", (await pide(N + "/vendor/agestyles/discounts", { h: moda.h })).d.sales?.some((x) => x.product_id === pid));
  // Por cantidad: gana la mejor, sin acumularse
  ok("rechaza una cantidad más cara", (await P(u, { action: "tiers", ...uno, tiers: [{ min_quantity: 3, amount: p }] }, moda.h)).s === 400); const tr = await P(u, { action: "tiers", ...uno, tiers: [{ min_quantity: 3, percent: 40 }] }, moda.h); ok("guarda desde 3 unidades", tr.s === 200, tr);
  const c = (await P(L + "/store/carts", { region_id: region }, ana.h)).d.cart; const linea = (d) => d.cart?.items?.[0]; let l = linea((await P(`${L}/store/carts/${c.id}/line-items?fields=%2Bitems.*`, { offer_id: o.id, quantity: 1 }, ana.h)).d); ok("una unidad: precio rebajado", cerca(l?.unit_price, r), l?.unit_price);
  const pon = async (n) => linea((await P(`${L}/store/carts/${c.id}/line-items/${l.id}?fields=%2Bitems.*`, { quantity: n }, ana.h)).d)?.unit_price; ok("tres unidades: precio por cantidad", cerca(await pon(3), t)); ok("al bajar a dos vuelve a la rebaja", cerca(await pon(2), r)); l = linea((await P(`${L}/store/carts/${c.id}/line-items?fields=%2Bitems.*`, { offer_id: o.id, quantity: 1 }, ana.h)).d); ok("al añadir otra suma tres y baja", l?.quantity === 3 && cerca(l.unit_price, t), l);
  // El pedido y el cupón parten del precio resultante
  const code = "REB" + X; await P(N + "/vendor/agestyles/coupons", { code, kind: "percent", value: 10, per_buyer: 5 }, moda.h); const x = await compra(ana, [[o, 1]], { cupon: code }); const id = x.grupo && pedidoDe(x.grupo, moda).id; const it = id && (await pide(`${N}/vendor/orders/${id}?fields=id,items.unit_price`, { h: moda.h })).d.order.items[0]; ok("el pedido cobra el precio rebajado", cerca(it?.unit_price, r), x.fin?.d ?? x.error); ok("el cupón descuenta sobre él", Math.abs(Number(x.cart?.discount_total) - r * 0.1) < 0.02, x.cart?.discount_total);
  // Precio normal por debajo: la rebaja deja de aplicarse; al subirlo no se infla el tachado
  const precio = (n) => P(`${N}/vendor/agestyles/products/${pid}/changes`, { sale: [{ variant_id: vid, price: n }] }, moda.h); const bajo = c2(p * 0.5); await precio(bajo); ok("con un precio normal menor manda el normal", cerca((await oferta()).calculated_amount, bajo)); await precio(c2(p * 2)); ok("subir el precio no infla el «antes»", cerca((await publico())?.sale?.before, p), await publico()); await precio(p); await P(u, { action: "tiers", ...uno, tiers: [] }, moda.h);
  // Termina a su hora: ni el catálogo ni el pago siguen con el precio viejo
  const h = ana.h; const y = (await P(L + "/store/carts", { region_id: region }, h)).d.cart; await P(`${L}/store/carts/${y.id}/line-items`, { offer_id: o.id, quantity: 1 }, h); await P(`${L}/store/carts/${y.id}/customer`, {}, h); await P(`${L}/store/carts/${y.id}`, { email: ana.email, shipping_address: dir, billing_address: dir }, h);
  const env = (await pide(`${L}/store/agestyles/shipping-options?cart_id=${y.id}`, { h })).d.shipping_options?.[moda.id]?.[0]; await P(`${L}/store/carts/${y.id}/shipping-methods`, { option_id: env?.id }, h);
  const paga = async () => { const pc = (await P(L + "/store/payment-collections", { cart_id: y.id }, h)).d.payment_collection; await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, h); };
  sql(`update price_list set ends_at=now()+interval '20 seconds' where deleted_at is null and id in (select x.price_list_id from price x join price_rule g on g.price_id=x.id where g.attribute='offer_id' and g.value='${o.id}')`); await precio(c2(p + 0.01)); await precio(p); // guardar el precio vacía la caché: el catálogo aprende la hora nueva
  ok("sigue rebajado hasta su hora", (await tarjeta())?.on_sale === true); await paga(); await espera(21);
  const k2 = await tarjeta(); ok("al acabar, el catálogo vuelve al precio normal", !k2?.on_sale && !k2?.sale, k2); const f = await P(`${L}/store/carts/${y.id}/complete`, {}, h); ok("no cobra el precio caducado y lo explica", f.s === 400 && /precio/.test(f.d.message ?? ""), f);
  ok("el carrito ya enseña el normal", cerca((await pide(`${L}/store/carts/${y.id}?fields=%2Bitems.*`, { h })).d.cart.items[0].unit_price, p)); await paga(); const g = await P(`${L}/store/carts/${y.id}/complete`, {}, h); ok("al confirmar de nuevo compra al precio normal", !!g.d.order_group, g); ok("repetir la confirmación devuelve el mismo pedido", (await P(`${L}/store/carts/${y.id}/complete`, {}, h)).d.order_group?.id === g.d.order_group?.id);
  // Terminar antes de tiempo y rebaja futura
  await P(u, rebaja, moda.h); const e = await Promise.all([1, 2].map(() => P(u, { action: "end_sale", ...uno }, moda.h))); ok("terminar antes de tiempo, también con doble toque", e.every((z) => z.s === 200) && listas() === 0 && cerca((await oferta()).calculated_amount, p), e);
  await P(u, { ...rebaja, starts_on: dia(2), ends_on: dia(4) }, moda.h); ok("una futura no se aplica ni se publica", cerca((await oferta()).calculated_amount, p) && !(await publico())); await P(u, { action: "end_sale", ...uno }, moda.h);
});

await bloque("36. Caja sin internet", async () => {
  const u = N + "/vendor/agestyles/agent-sales", hace = (h) => new Date(Date.now() - h * 3600e3).toISOString();
  const yo = async (t) => (await pide(N + "/vendor/members/me?fields=id,member.id,member.email", { h: t.h })).d.seller_member?.member?.id;
  const [duena, agente] = [await yo(moda), await yo(gestor)];
  if (!ok("la app sabe qué persona vende", !!duena && !!agente && duena !== agente, { duena, agente })) return;
  const cat = await pide(u + "?view=catalog", { h: moda.h }); const loc = await almacenDe(moda);
  const o = cat.d.offers?.find((x) => x.sku && x.price && (x.available[loc] ?? 0) >= 4);
  if (!ok("el catálogo que se guarda trae precio, SKU y existencias", !!o, cat)) return;
  ok("y la tasa se puede leer", (await pide(N + "/vendor/agestyles/currency", { h: moda.h })).s === 200);
  const a = stock(o.sku), sold = hace(26);
  const venta = (id, mas = {}) => ({ request_id: `lab-caja-${id}-${X}`, member_id: duena, sold_at: sold, sent_at: new Date().toISOString(), location_id: loc, payment_method: "cash", lines: [{ offer_id: o.id, quantity: 1, unit_price: 7.35 }], ...mas });

  const [v1, v2] = await Promise.all([P(u, venta("a"), moda.h), P(u, venta("a"), moda.h)]);
  const s = v1.d.agent_sale; ok("dos envíos de la misma venta son una", v1.s === 201 && v2.s === 201 && s?.id === v2.d.agent_sale?.id, { v1, v2 });
  ok("y descuentan una sola vez", stock(o.sku).fisico === a.fisico - 1, { a, ahora: stock(o.sku) });
  ok("queda con la hora a la que se cobró", Math.abs(Date.parse(s?.created_at) - Date.parse(sold)) < 5000, s);
  ok("y con el precio cobrado", s?.lines?.[0]?.unit_price === 7.35 && Number(s?.total) === 7.35, s);
  const m = (await pide(N + "/vendor/agestyles/inventory-movements?limit=100&type=venta", { h: moda.h })).d.inventory_movements?.find((x) => x.sku === o.sku && /sin conexión/.test(x.reason ?? ""));
  ok("el movimiento lleva la misma hora y dice que fue sin conexión", !!m && Math.abs(Date.parse(m.created_at) - Date.parse(sold)) < 5000, m);
  const dia = s?.created_at?.slice(0, 10); const lista = await pide(`${u}?from=${dia}&to=${dia}&limit=100`, { h: moda.h }); ok("sale en los informes de su día", lista.d.agent_sales?.some((x) => x.id === s?.id), lista);

  const reloj = await P(u, venta("b", { sold_at: hace(-3.5), sent_at: hace(-4) }), moda.h);
  ok("con el reloj adelantado se guarda la hora de verdad", reloj.s === 201 && Math.abs(Date.parse(reloj.d.agent_sale.created_at) - Date.parse(hace(0.5))) < 10000, reloj);
  const antes = stock(o.sku); const no = async (nombre, r, estados, texto) => { const x = await r; ok(nombre, estados.includes(x.s) && (!texto || texto.test(x.d?.message ?? "")), x); };
  await no("una hora futura se rechaza", P(u, venta("c", { sold_at: hace(-2), sent_at: undefined }), moda.h), [400], /posterior/);
  await no("más de 7 días se rechaza", P(u, venta("d", { sold_at: hace(24 * 8) }), moda.h), [400], /7 días/);
  await no("sin existencias se rechaza con el motivo", P(u, venta("e", { lines: [{ offer_id: o.id, quantity: antes.fisico + 1, unit_price: 5 }] }), moda.h), [400], /stock/);
  await no("un producto retirado se rechaza", P(u, venta("f", { lines: [{ offer_id: "offer_noexiste", quantity: 1, unit_price: 5 }] }), moda.h), [404]);
  await no("no se envía como otra persona", P(u, venta("g"), gestor.h), [401], /otra persona/);
  await no("ni a otra tienda", P(u, venta("h", { member_id: undefined }), bodega.h), [400, 403, 404]);
  await no("solo lectura no puede vender", P(u, venta("i", { member_id: undefined }), lectura.h), [403]);
  await no("sin sesión tampoco", P(u, venta("j"), { "x-seller-id": moda.id }), [401]);
  ok("nada de eso movió existencias", stock(o.sku).fisico === antes.fisico, { antes, ahora: stock(o.sku) });
  await no("el gestor no lee la venta de la dueña repitiendo su clave", P(u, venta("a", { member_id: agente }), gestor.h), [400], /Otra persona/);

  const corregida = await P(u, venta("e"), moda.h); ok("corregida y reenviada con la misma clave, se registra", corregida.s === 201 && stock(o.sku).fisico === antes.fisico - 1, corregida);
  const vieja = await P(u, { location_id: loc, payment_method: "cash", lines: [{ offer_id: o.id, quantity: 1, unit_price: 5 }] }, moda.h); ok("una app anterior sigue vendiendo", vieja.s === 201 && Date.now() - Date.parse(vieja.d.agent_sale.created_at) < 60000, vieja);
});

await bloque("37. Foto con precio y enlace con una selección", async () => {
  const foto = async (id, t, q = "") => { const r = await fetch(`${N}/vendor/agestyles/products/${id}/photo${q}`, { headers: { "x-publishable-api-key": KEY, accept: "image/jpeg", ...(t?.h ?? {}) } }); if (r.status === 429) { await espera(61); return foto(id, t, q); } const b = Buffer.from(await r.arrayBuffer()); return { s: r.status, tipo: r.headers.get("content-type"), b, d: r.status === 200 ? undefined : b.toString("utf8").slice(0, 300) }; };
  // Ancho y alto escritos en la cabecera SOF del JPEG.
  const medida = (b) => { for (let i = 2; i < b.length - 9; ) { if (b[i] !== 0xff) return null; const m = b[i + 1]; if (m >= 0xc0 && m <= 0xc3) return `${b.readUInt16BE(i + 7)}x${b.readUInt16BE(i + 5)}`; i += 2 + b.readUInt16BE(i + 2); } return null; };
  const con = (await ofertas(moda.id)).filter((o) => o.inventory_quantity >= 1); const ids = [...new Set(con.map((o) => o.product_id))]; const ajeno = (await ofertas(bodega.id)).find((o) => !ids.includes(o.product_id)).product_id;
  const f = await foto(ids[0], moda); if (!ok("sale un JPEG de 1080×1350", f.s === 200 && /image\/jpeg/.test(f.tipo ?? "") && medida(f.b) === "1080x1350", { s: f.s, tipo: f.tipo, medida: f.s === 200 ? medida(f.b) : null, d: f.d })) return;
  const otra = await foto(ids[0], moda, "?currency=usd&position=top&name=false"); ok("los ajustes cambian la imagen", otra.s === 200 && !otra.b.equals(f.b), otra.d);
  ok("quien solo consulta también puede", (await foto((await ofertas(lectura.id))[0].product_id, lectura)).s === 200);
  ok("no se hace la de otra tienda", (await foto(ajeno, moda)).s === 404); ok("ni con la cuenta de una tienda y el id de otra", (await foto(ids[0], { h: { ...bodega.h, "x-seller-id": moda.id } })).s >= 400); ok("ni sin sesión", (await foto(ids[0], null)).s === 401);
  const cat = async (q) => (await pide(`${L}/store/agestyles/catalog?region_id=${region}&seller_id=${moda.id}&${q}`)).d; const orden = ids.slice(0, 3).reverse();
  const s = await cat(`product_ids=${[...orden, "prod_NOEXISTE", ajeno, "%3Cb%3E"].join(",")}`); ok("el enlace enseña solo los marcados, en su orden", JSON.stringify(s.products?.map((p) => p.id)) === JSON.stringify(orden), s.products?.map((p) => p.id));
  ok("con precio y su forma de comprar", s.products?.every((p) => p.price > 0 && !p.sold_out && p.sellers.every((t) => t.id === moda.id)), s.products?.[0]); ok("uno inventado no enseña toda la tienda", (await cat("product_ids=nada")).count === 0);
});

await bloque("38. Clientes", async () => {
  const u = N + "/vendor/agestyles/customers"; const tel = `5${String(Date.now()).slice(-7)}`, clave = "53" + tel; const q = async (t, x = "") => pide(`${u}?q=${encodeURIComponent(x)}`, { h: t.h });
  const alta = await Promise.all([1, 2].map(() => P(u, { name: "Marta " + X, phone: `${tel.slice(0, 4)} ${tel.slice(4)}`, note: "Prefiere talla M" }, moda.h))); if (!ok("se añade a mano y el doble toque deja una", alta.every((r) => r.s === 200 && r.d.customer.key === clave) && sql(`select count(*) from agestyles_store_customer where buyer_key='${clave}'`) === "1", alta)) return;
  ok("otro nombre con ese teléfono avisa", (await P(u, { name: "Otra", phone: "+53" + tel }, moda.h)).s === 400); ok("sin teléfono válido no se guarda", (await P(u, { name: "Ana", phone: "123" }, moda.h)).s === 400);
  const c = await comprador("marta"); const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 3)[0]; const antes = dir.phone; let x, y;
  try { dir.phone = "+53 " + tel; x = await compra(c, [[o, 1]]); dir.phone = tel; y = await compra(c, [[o, 1]]); } finally { dir.phone = antes; }
  if (!ok("compra dos veces", !!x.grupo && !!y.grupo, x.error ?? y.error)) return; const p1 = pedidoDe(x.grupo, moda), p2 = pedidoDe(y.grupo, moda);
  const total = async (id) => Number((await pide(`${N}/vendor/orders/${id}?fields=id,total`, { h: moda.h })).d.order.total); const t1 = await total(p1.id), t2 = await total(p2.id);
  let l = (await q(moda, tel)).d; const m = l.customers?.[0]; ok("se une a la ficha con sus pedidos y su gasto", l.count === 1 && m.name === "Marta " + X && m.orders === 2 && Math.abs(m.spent - t1 - t2) < 0.01, { l, t1, t2 });
  ok("se busca por nombre", (await q(moda, "marta " + X.toLowerCase())).d.count === 1); ok("no enseña el correo", !JSON.stringify([l, (await pide(`${u}/${clave}`, { h: moda.h })).d]).includes("@"));
  await P(`${N}/vendor/agestyles/orders/${p2.id}/cancel`, {}, moda.h); l = (await q(moda, tel)).d; ok("el cancelado no cuenta", l.customers[0].orders === 1 && Math.abs(l.customers[0].spent - t1) < 0.01, l);
  const g = (await pide(`${u}?sort=spent`, { h: moda.h })).d.customers; ok("ordena por gasto", g.length > 0 && g.every((e, i) => !i || g[i - 1].spent >= e.spent), g.map((e) => e.spent));
  ok("la nota se cambia", (await P(`${u}/${clave}`, { note: "Paga en efectivo" }, moda.h)).d.customer?.note === "Paga en efectivo"); const ficha = (await pide(`${u}/${clave}`, { h: moda.h })).d; ok("la ficha lista sus pedidos", ficha.orders?.some((e) => e.id === p1.id) && ficha.customer.note === "Paga en efectivo", ficha);
  ok("otra tienda no la ve ni la abre", (await q(bodega, tel)).d.count === 0 && (await pide(`${u}/${clave}`, { h: bodega.h })).s === 404 && (await P(`${u}/${clave}`, { note: "x" }, bodega.h)).s === 404); ok("ni usando el id de la tienda ajena", (await pide(u, { h: { ...bodega.h, "x-seller-id": moda.id } })).s >= 400);
  ok("solo lectura ve pero no escribe", (await q(lectura)).s === 200 && (await P(u, { name: "No", phone: "51112233" }, lectura.h)).s === 403); ok("almacén no entra", (await q(almacen)).s === 403); ok("sin sesión tampoco", (await pide(u)).s === 401);
  const csv = await pide(u + "/export", { h: moda.h }); ok("titular exporta el CSV", csv.s === 200 && String(csv.d).includes(tel), csv); ok("quien no administra no exporta", (await pide(u + "/export", { h: lectura.h })).s === 403);
  const b = await P(L + "/store/agestyles/account/delete", { password: "Laboratorio-2026" }, c.h); ok("el comprador borra su cuenta", b.s === 200, b); ok("con un pedido en camino sigue en la lista", (await q(moda, tel)).d.count === 1);
  const d = (await pide(`${N}/vendor/orders/${p1.id}?fields=id,items.id,items.quantity`, { h: moda.h })).d.order; await avanza(moda, p1.id, d.items.map((i) => ({ id: i.id, quantity: i.quantity })), await almacenDe(moda));
  // El trabajo diario termina el borrado: aquí se comprueba con la cuenta de otra compra ya cerrada.
  const e = await comprador("olga"), tel2 = `5${String(Date.now() + 7).slice(-7)}`; try { dir.phone = tel2; y = await compra(e, [[o, 1]]); } finally { dir.phone = antes; } if (!ok("otra compradora compra", !!y.grupo, y.error)) return; const pe = pedidoDe(y.grupo, moda).id;
  await P(`${u}/53${tel2}`, { note: "Nota de Olga" }, moda.h); await P(`${N}/vendor/agestyles/orders/${pe}/cancel`, {}, moda.h); await P(L + "/store/agestyles/account/delete", { password: "Laboratorio-2026" }, e.h);
  ok("al anonimizarse desaparecen la ficha y la nota", (await q(moda, tel2)).d.count === 0 && sql(`select count(*) from agestyles_store_customer where buyer_key='53${tel2}'`) === "0");
});

// AG-228. No llama a ningún proveedor: vale con el laboratorio sin claves de IA. Si las tuviera, las comprobaciones
// de «sin configurar» se saltan (gastarían llamadas reales) y el resto sirve igual.
await bloque("39. Ayudas con IA: borradores desde fotos, texto para anunciar y lector de catálogos", async () => {
  const ia = N + "/vendor/agestyles/ai-studio", alta = N + "/vendor/agestyles/products";
  const estado = (await pide(ia, { h: moda.h })).d; const conIA = !!estado.photo_products; const foto = { image_url: "https://ejemplo.invalid/foto.webp" };
  ok("el estado dice cuántos usos quedan", estado.allowed === true && Number.isInteger(estado.used) && Number.isInteger(estado.limit), estado);

  // Crear los borradores de la lista.
  const cuenta = (id) => sql(`select count(*) from product where metadata->>'agestyles_request_id'='${moda.id}:${id}' and deleted_at is null`);
  const intento = `lab-228-${X}-a`; const cuerpo = { request_id: intento, draft: true, title: "Tenis desde foto", description: "Tenis blancos.", variants: [{ title: "Única" }], sale: { price: 12.5, stock: 3 } };
  const [a, b] = await Promise.all([P(alta, cuerpo, moda.h), P(alta, cuerpo, moda.h)]);
  if (!ok("doble toque: los dos responden con el mismo borrador", a.s === 201 && b.s === 201 && a.d.product.id === b.d.product.id && a.d.product.status === "draft", [a, b])) return;
  const id = a.d.product.id; ok("solo existe uno, con una sola oferta", cuenta(intento) === "1" && sql(`select count(*) from offer where product_id='${id}' and deleted_at is null`) === "1");
  const ficha = (await pide(`${alta}/${id}/changes`, { h: moda.h })).d; ok("guarda precio y existencias", ficha.sale?.[0]?.price === 12.5 && ficha.sale?.[0]?.available === 3, ficha);
  const otraVez = await P(alta, { ...cuerpo, title: "Otro nombre", sale: { price: 99 } }, moda.h); ok("repetir el intento no crea ni cambia el precio", otraVez.d.product?.id === id && (await pide(`${alta}/${id}/changes`, { h: moda.h })).d.sale[0].price === 12.5, otraVez);
  const ajena = await P(alta, { ...cuerpo, sale: undefined }, bodega.h); ok("el mismo intento en otra tienda es otro producto", ajena.s === 201 && ajena.d.product.id !== id, ajena);
  ok("precio 0 se rechaza sin crear nada", (await P(alta, { ...cuerpo, request_id: intento + "0", sale: { price: 0 } }, moda.h)).s === 400 && cuenta(intento + "0") === "0");
  ok("solo lectura no puede crear", (await P(alta, { ...cuerpo, request_id: intento + "1" }, lectura.h)).s >= 400); ok("sin sesión tampoco", (await P(alta, cuerpo, {})).s === 401);
  const uno = await P(alta, { title: "Alta normal", variants: [{ title: "Única" }] }, moda.h); ok("el alta de siempre sigue publicando", uno.d.product?.status === "published", uno);

  // Leer una foto: permisos y direcciones, sin llegar a la IA.
  ok("la foto tiene que ser de AgeStyles, o la IA no está configurada", (await P(ia + "/photo-product", foto, moda.h)).s === 400);
  ok("el gestor no puede usar la IA", (await P(ia + "/photo-product", foto, gestor.h)).s >= 400); ok("solo lectura tampoco", (await P(ia + "/photo-product", foto, lectura.h)).s >= 400); ok("sin sesión tampoco", (await P(ia + "/photo-product", foto, {})).s === 401);
  ok("nada de eso gastó el cupo", (await pide(ia, { h: moda.h })).d.used === estado.used);

  // Texto para anunciar: el precio real y el enlace.
  const borrador = await P(ia + "/announce", { product_ids: [id] }, moda.h); ok("un borrador no se anuncia", borrador.s === 400 && /publicado/.test(borrador.d.message ?? ""), borrador);
  ok("la dueña lo publica", (await P(`${alta}/${id}/changes`, { publish: true }, moda.h)).s === 200);
  if (!conIA) {
    const t = await P(ia + "/announce", { product_ids: [id] }, moda.h); ok("sin IA sale igual, con nombre, precio en USD y CUP y enlace", t.s === 200 && t.d.ai === false && /\*Tenis desde foto\*/.test(t.d.text) && /Precio: 12,50 USD/.test(t.d.text) && /https:\/\/\S+\/productos\//.test(t.d.text), t); console.log("    " + String(t.d.text).replace(/\n/g, "\n    "));
  }
  ok("otra tienda no puede anunciarlo", (await P(ia + "/announce", { product_ids: [id] }, bodega.h)).s === 404); ok("más de 10 se rechaza", (await P(ia + "/announce", { product_ids: Array.from({ length: 11 }, (_, i) => "prod_" + i) }, moda.h)).s === 400);
  ok("el gestor no puede", (await P(ia + "/announce", { product_ids: [id] }, gestor.h)).s >= 400); ok("sin sesión tampoco", (await P(ia + "/announce", { product_ids: [id] }, {})).s === 401);

  // Leer con IA un archivo de una solicitud «Trae tu catálogo».
  const V = N + "/vendor/agestyles/catalog-requests", D = A + "/admin/agestyles/catalog-requests";
  sql(`update agestyles_catalog_request set status='canceled', closed_at=now() where seller_id='${moda.id}' and status in ('draft','received','preparing','needs_info')`);
  const sol = (await P(V, { currency: "usd", links: [] }, moda.h)).d.catalog_request.id;
  const sube = async (nombre, bytes) => (await (await fetch(`${V}/${sol}/files?name=${nombre}`, { method: "POST", headers: { "x-publishable-api-key": KEY, ...moda.h, "content-type": "application/octet-stream" }, body: bytes })).json()).file?.id;
  const pdf = (paginas) => Buffer.from(`%PDF-1.4\n1 0 obj <</Type /Pages /Kids [2 0 R] /Count ${paginas}>> endobj\n%%EOF`);
  const una = await sube("una.pdf", pdf(1)), larga = await sube("larga.pdf", pdf(40)), hoja = await sube("hoja.csv", Buffer.from("nombre;precio\nVela;2\n")); const lee = (f, h) => P(`${D}/${sol}/files/${f}/read`, undefined, h);
  ok("no se lee antes de enviarla", (await lee(una, admin)).s === 404); await P(`${V}/${sol}/send`, {}, moda.h);
  const gastadas = () => sql("select count(*) from agestyles_ai_request where seller_id='agestyles_admin'"); const antes = gastadas();
  ok("una tienda no puede leer catálogos", (await lee(una, moda.h)).s === 401); ok("sin sesión tampoco", (await lee(una, {})).s === 401);
  const texto = await lee(hoja, admin); ok("un archivo que no es PDF ni foto se rechaza", texto.s === 400 && /PDF o una foto/.test(texto.d.message ?? ""), texto);
  const largo = await lee(larga, admin); ok("40 páginas se rechazan", largo.s === 400 && /40 páginas/.test(largo.d.message ?? ""), largo);
  if (!conIA) { const r = await lee(una, admin); ok("sin IA configurada lo dice en español", r.s === 400 && /no está configurada/.test(r.d.message ?? ""), r); }
  ok("nada de eso gastó el tope diario", gastadas() === antes);
});

// AG-235 y AG-238.
await bloque("40. Existencias desde la ficha y aviso al agotarse", async () => {
  await contacto(moda); const u = N + "/vendor/agestyles/inventory-movements";
  const alta = await P(N + "/vendor/agestyles/products", { title: "Existencias " + X, description: "Lab", attributes: [{ title: "Talla", values: ["S", "M"], is_variant_axis: true }], variants: [{ title: "S", options: { Talla: "S" } }, { title: "M", options: { Talla: "M" } }] }, moda.h);
  if (!ok("la dueña crea un producto con dos tallas", alta.s === 201, alta)) return; const id = alta.d.product.id, f = `${N}/vendor/agestyles/products/${id}/changes`; const lee = async () => (await pide(f + "?full=1", { h: moda.h })).d;
  const v = (await pide(`${N}/vendor/products/${id}?fields=id,variants.id,variants.title`, { h: moda.h })).d.product.variants; const S = v.find((x) => x.title === "S").id, M = v.find((x) => x.title === "M").id; const fila = (d, x) => d.sale?.find((e) => e.variant_id === x);
  ok("sin inventario no hay dónde sumar", (await lee()).sale?.every((e) => e.stock_at === null && e.available === null));
  const pon = await P(f, { sale: [{ variant_id: S, price: 20, stock: 5 }, { variant_id: M, price: 20 }] }, moda.h); if (!ok("pone precio a las dos y existencias a una", pon.s === 200, pon)) return;

  // La ficha entera en una respuesta.
  let d = await lee(); const s = fila(d, S)?.stock_at, m = fila(d, M)?.stock_at;
  if (!ok("la ficha dice dónde se cambian las existencias de cada talla", !!s?.inventory_item_id && !!m?.inventory_item_id && s.inventory_item_id !== m.inventory_item_id && s.location_id === await almacenDe(moda), d.sale)) return;
  const con = (await pide(`${N}/vendor/agestyles/products/${om[0].product_id}/changes?full=1`, { h: moda.h })).d; ok("trae las fotos", !!con.media?.thumbnail && Array.isArray(con.media.images), con.media);
  ok("trae las rebajas y las características", Array.isArray(con.discounts) && con.discounts.length > 0 && Array.isArray(con.specifications?.fields) && typeof con.specifications.can_edit === "boolean", { r: con.discounts, c: con.specifications });
  const corta = (await pide(f, { h: moda.h })).d; ok("sin full=1 responde lo de siempre", !("media" in corta) && !("discounts" in corta) && !("specifications" in corta) && corta.sale?.length === 2, Object.keys(corta));

  // Alta y baja; el mismo intento no cuenta dos veces.
  const mueve = (type, quantity, intento, donde = s, h = moda.h) => P(u, { ...donde, type, quantity, reason: "Desde la ficha", ...(intento ? { request_id: `lab-40-${X}-${intento}` } : {}) }, h); const hay = async (x = S) => fila(await lee(), x)?.available;
  const historial = async (donde) => (await pide(`${u}?inventory_item_id=${donde.inventory_item_id}&limit=100`, { h: moda.h })).d.count;
  const a = await mueve("alta", 3, "alta"); ok("alta de 3: quedan 8", a.s === 201 && a.d.inventory_movement.quantity_after === 8 && await hay() === 8, a);
  const b = await mueve("baja", 2, "baja"); ok("baja de 2: quedan 6", b.s === 201 && b.d.inventory_movement.delta === -2 && await hay() === 6, b);
  const a2 = await mueve("alta", 3, "alta"), b2 = await mueve("baja", 2, "baja"); ok("repetir los dos intentos devuelve lo ya guardado", a2.d.inventory_movement?.id === a.d.inventory_movement.id && b2.d.inventory_movement?.id === b.d.inventory_movement.id && await hay() === 6, [a2, b2]);
  const n = await historial(s); const juntos = await Promise.all([1, 2, 3, 4, 5].map(() => mueve("alta", 4, "paralelo"))); const ids = new Set(juntos.map((r) => r.d.inventory_movement?.id));
  ok("cinco envíos a la vez del mismo intento suman una vez", juntos.every((r) => r.s === 201) && ids.size === 1 && await hay() === 10 && await historial(s) === n + 1, juntos.map((r) => [r.s, r.d.message ?? r.d.inventory_movement?.id]));
  const varios = await Promise.all([1, 2, 3].map((i) => mueve("baja", 1, "distinto-" + i))); ok("tres intentos distintos a la vez cuentan los tres", varios.every((r) => r.s === 201) && await hay() === 7, varios.map((r) => r.s));
  const dos = await Promise.all([mueve("baja", 1, "dos-s"), mueve("alta", 2, "dos-m", m)]); ok("dos tallas a la vez, cada una lo suyo", dos.every((r) => r.s === 201) && await hay() === 6 && await hay(M) === 2, dos);
  const raro = await P(u, { ...s, type: "alta", quantity: 1, request_id: "corto" }, moda.h); ok("un intento mal formado se rechaza", raro.s === 400, raro); for (const q of [0, -1, 1.5, "x"]) ok(`cantidad ${q} se rechaza`, (await mueve("alta", q, null)).s === 400);

  // Ni por debajo de cero ni de lo reservado.
  const cero = await mueve("baja", 7, "cero"); ok("no se puede bajar de cero", cero.s === 400 && await hay() === 6, cero);
  const carrera = await Promise.all([1, 2].map((i) => mueve("baja", 2, "carrera-" + i, m))); ok("dos bajas a la vez de las últimas: solo una", carrera.filter((r) => r.s === 201).length === 1 && carrera.filter((r) => r.s === 400).length === 1 && await hay(M) === 0, carrera);
  const o = (await ofertas(moda.id)).find((e) => e.variant_id === S); const c = o && await compra(ana, [[o, 2]]); if (ok("un pedido reserva 2", !!c?.grupo && await hay() === 4, c?.error ?? c?.fin?.d ?? "sin oferta")) {
    const r = await mueve("baja", 5, "reserva"); ok("no se puede bajar de lo reservado", r.s === 400 && /reservadas/.test(r.d.message ?? ""), r); ok("tampoco con un ajuste", (await mueve("ajuste", 1, "ajuste")).s === 400);
    const justo = await mueve("baja", 4, "justo"); ok("sí hasta dejar justo lo reservado", justo.s === 201 && justo.d.inventory_movement.quantity_after === 2 && await hay() === 0, justo);
  }

  // Permisos.
  const antes = await historial(s); const [suyo, sitio] = sql(`select x.inventory_item_id||'|'||l.location_id from ${sql("select table_name from information_schema.columns where column_name='inventory_item_id' and table_name like '%seller%' limit 1")} x join inventory_level l on l.inventory_item_id=x.inventory_item_id and l.deleted_at is null where x.seller_id='${lectura.id}' and x.deleted_at is null limit 1`).split("|");
  const nolee = await P(u, { inventory_item_id: suyo, location_id: sitio, type: "alta", quantity: 1 }, lectura.h); ok("solo lectura no puede, ni en su tienda", !!sitio && nolee.s === 403, [suyo, sitio, nolee]);
  ok("otra tienda no puede", (await mueve("alta", 1, "ajena", s, bodega.h)).s === 404); ok("ni usando el id de esta", (await mueve("alta", 1, "ajena2", s, { ...bodega.h, "x-seller-id": moda.id })).s >= 400); ok("ni repitiendo un intento de esta", (await mueve("alta", 3, "alta", s, bodega.h)).s === 404);
  ok("el gestor de pedidos no puede", (await mueve("alta", 1, "gestor", s, gestor.h)).s === 403); ok("sin sesión tampoco", (await mueve("alta", 1, "nadie", s, {})).s === 401); ok("la ficha tampoco la abre otra tienda", (await pide(f + "?full=1", { h: bodega.h })).s >= 400); ok("nada de eso quedó en el historial", await historial(s) === antes);

  // Con cuántas unidades avisar.
  const w = N + "/vendor/agestyles/stock-alert"; const aviso = async (t = moda) => (await pide(w, { h: t.h })).d; const meta = () => sql(`select metadata - 'agestyles_stock_alert' from seller where id='${moda.id}'`);
  sql(`update seller set metadata = metadata - 'agestyles_stock_alert' where id='${moda.id}'`); const resto = meta(); ok("por defecto avisa solo al agotarse", (await aviso()).threshold === 0 && (await aviso()).can_edit === true, await aviso());
  const tres = await P(w, { threshold: 3 }, moda.h); ok("la titular lo cambia", tres.s === 200 && tres.d.threshold === 3 && (await aviso()).threshold === 3, tres); ok("sin tocar los demás datos de la tienda", meta() === resto); ok("ni el de otra tienda", (await aviso(bodega)).threshold === 0);
  for (const mal of [-1, 21, 1.5, "5", "muchas", null, undefined]) { const r = await P(w, { threshold: mal }, moda.h); ok(`rechaza ${JSON.stringify(mal) ?? "vacío"}`, r.s === 400, r); } ok("y sigue en 3", (await aviso()).threshold === 3);
  ok("el gestor lo ve pero no lo cambia", (await aviso(gestor)).can_edit === false && (await P(w, { threshold: 1 }, gestor.h)).s === 403); ok("almacén tampoco lo cambia", (await P(w, { threshold: 1 }, almacen.h)).s === 403); ok("solo lectura tampoco", (await P(w, { threshold: 1 }, lectura.h)).s === 403);
  ok("otra tienda no cambia el de esta", (await P(w, { threshold: 1 }, { ...bodega.h, "x-seller-id": moda.id })).s >= 400); ok("sin sesión tampoco", (await P(w, { threshold: 1 }, {})).s === 401 && (await aviso()).threshold === 3);
  const persona = JSON.parse(Buffer.from(gestor.h.authorization.split(".")[1], "base64url")).actor_id, donde = `seller_id='${moda.id}' and member_id='${persona}'`, rol = sql(`select role_id from seller_member where ${donde}`);
  try { sql(`update seller_member set role_id='role_seller_administration' where ${donde}`); const r = await P(w, { threshold: 20 }, gestor.h); ok("la administración de la tienda sí, hasta 20", !!rol && r.s === 200 && (await aviso()).threshold === 20, { rol, r }); } finally { sql(`update seller_member set role_id='${rol}' where ${donde}`); }
  ok("vuelve a 0", (await P(w, { threshold: 0 }, moda.h)).d.threshold === 0);
});

await bloque("41. Codificadores: cambiar nombre y eliminar tallas, marcas y familias", async () => {
  const C = A + "/admin/agestyles/codifiers/attributes", M = A + "/admin/product-attributes", F = A + "/admin/catalog-families";
  const borra = (u, h = admin) => pide(u, { method: "DELETE", h });
  const crea = async (nombre, tallas) => (await P(M, { name: nombre, handle: `talla-lab-${X}-${tallas[0]}`.toLowerCase(), type: "multi_select", is_variant_axis: true, is_filterable: true, metadata: { agestyles_codifier: "size", size_type: `lab-${X}` }, values: tallas.map((name, rank) => ({ name, rank })) }, admin)).d.product_attribute;
  const tipo = await crea(`Talla de lab ${X}`, ["A1", "A2", "A3"]);
  if (!ok("se crea un tipo de talla", !!tipo?.id, tipo)) return;
  const v = (n) => tipo.values.find((x) => x.name === n).id; const uno = `${C}/${tipo.id}`;

  const uso = await pide(uno, { h: admin }); ok("nadie lo usa", uso.s === 200 && uso.d.products === 0, uso);
  ok("sin sesión no se puede", (await borra(uno, {})).s === 401);
  ok("una tienda no puede", (await borra(uno, moda.h)).s >= 401);
  ok("la ruta de Mercur sigue cerrada", (await borra(`${M}/${tipo.id}/values/${v("A1")}`)).s === 404);

  // La talla renombrada tiene que seguir enlazada a una opción viva: si no, no se podría vender.
  const enlace = () => sql(`select ov.value from product_attribute_value v join product_option_value ov on ov.id=v.product_option_value_id and ov.deleted_at is null where v.id='${v("A1")}'`);
  const r = await P(`${uno}/values/${v("A1")}`, { name: "B1" }, admin); ok("una talla libre cambia de nombre", r.s === 200, r);
  ok("y queda enlazada a su opción nueva", enlace() === "B1", enlace());
  const opciones = () => sql(`select string_agg(ov.value, ',' order by ov.value) from product_attribute a join product_option_value ov on ov.option_id=a.product_option_id and ov.deleted_at is null where a.id='${tipo.id}'`);
  ok("el nombre antiguo desaparece de la opción", opciones() === "A2,A3,B1", opciones());
  ok("un nombre repetido se rechaza", (await P(`${uno}/values/${v("A1")}`, { name: "a2" }, admin)).s === 400);
  const dos = await Promise.all([borra(`${uno}/values/${v("A3")}`), borra(`${uno}/values/${v("A3")}`)]);
  ok("el doble toque borra una talla una vez", dos.some((x) => x.s === 200) && dos.every((x) => x.s < 500), dos);

  const cat = (await pide(A + "/admin/agestyles/codifiers/categories", { h: admin })).d.categories[0].id;
  const prod = sql(`select product_id from offer where seller_id='${moda.id}' and deleted_at is null limit 1`);
  sql(`insert into product_attribute_value_link (id, product_id, product_attribute_value_id) values ('lab243${X}', '${prod}', '${v("A2")}')`);
  const enUso = await borra(`${uno}/values/${v("A2")}`); ok("la talla en uso no se borra y dice cuántos", enUso.s === 400 && /La usa 1 producto/.test(enUso.d.message), enUso);
  ok("ni se renombra", (await P(`${uno}/values/${v("A2")}`, { name: "Z" }, admin)).s === 400);
  ok("ni se borra su tipo", (await borra(uno)).s === 400);
  ok("el tipo sí cambia de nombre", (await P(uno, { name: `Talla de prueba ${X}` }, admin)).s === 200);
  ok("pero tiene que empezar por «Talla»", (await P(uno, { name: "Prueba" }, admin)).s === 400);
  sql(`delete from product_attribute_value_link where id='lab243${X}'`);
  ok("sin uso, el tipo se borra", (await borra(uno)).s === 200); ok("y ya no está", (await pide(uno, { h: admin })).s === 404);

  const fam = (await P(F, { handle: `lab-${X}`.toLowerCase(), name: `Lab ${X}`, category_id: cat, fields: [{ attribute_handle: "material", key: "Material", type: "text", required: false, options: [] }] }, admin)).d.family;
  if (!ok("se crea una familia", !!fam?.id, fam)) return;
  const fu = `${F}/${fam.id}`;
  ok("cambia de nombre", (await P(fu, { name: `Laboratorio ${X}` }, admin)).d.catalog_family?.name === `Laboratorio ${X}`);
  ok("se deja de ofrecer", (await P(fu, { is_active: false }, admin)).d.catalog_family?.is_active === false);
  sql(`update product set metadata = coalesce(metadata,'{}'::jsonb) || '{"catalog_family_id":"${fam.id}"}' where id='${prod}'`);
  const famUso = await borra(fu); ok("en uso no se borra", famUso.s === 400 && /La usa 1 producto/.test(famUso.d.message), famUso);
  sql(`update product set metadata = metadata - 'catalog_family_id' where id='${prod}'`);
  ok("una tienda no puede borrarla", (await borra(fu, moda.h)).s >= 401);
  ok("sin uso se borra", (await borra(fu)).s === 200); ok("y ya no está", (await pide(fu, { h: admin })).s === 404);
});

console.log(`\n${bien} bien, ${malos.length} mal`); for (const m of malos) console.log(" ✖", m);
