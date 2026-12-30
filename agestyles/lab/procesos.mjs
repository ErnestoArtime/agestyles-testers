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
    const c = (await pide(A + "/admin/product-changes?limit=50", { h: admin })).d.product_changes.find((x) => x.product_id === id); ok("aparece en revisión de administración", !!c); ok("administración lo aprueba", (await P(`${A}/admin/agestyles/product-changes/${c?.id}`, { decision: "approve" }, admin)).s === 200);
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

await bloque("42. Ficha de producto: talla, categoría, costo, ocultar, archivar y eliminar", async () => {
  await contacto(moda);
  let ls = (await pide(N + "/vendor/product-attributes?limit=200&fields=id,name,is_variant_axis,product_id,*values", { h: moda.h })).d.product_attributes ?? [];
  if (!ls.some((x) => x.is_variant_axis && !x.product_id && x.values?.length >= 4)) {
    await P(A + "/admin/product-attributes", { name: "Talla de ficha " + X, handle: "talla-ficha-" + X.toLowerCase(), type: "multi_select", is_variant_axis: true, is_filterable: true, metadata: { agestyles_codifier: "size", size_type: "ficha" }, values: ["S", "M", "L", "XL"].map((name, rank) => ({ name, rank })) }, admin);
    ls = (await pide(N + "/vendor/product-attributes?limit=200&fields=id,name,is_variant_axis,product_id,*values", { h: moda.h })).d.product_attributes ?? [];
  }
  const l = ls.find((x) => x.is_variant_axis && !x.product_id && x.values?.length >= 4); if (!ok("hay una lista de tallas", !!l)) return; const [a, b, c, d] = l.values;
  const cats = (await pide(N + "/vendor/product-categories?limit=100&fields=id,name", { h: moda.h })).d.product_categories;
  const crea = async (titulo) => {
    const n = await P(N + "/vendor/agestyles/products", { title: titulo, description: "Lab", categories: [{ id: cats[0].id }], attributes: [{ id: l.id, value_ids: [a.id, b.id] }], variants: [a, b].map((v) => ({ title: v.name, options: { [l.name]: v.name } })) }, moda.h);
    const id = n.d.product?.id, u = `${N}/vendor/agestyles/products/${id}/changes`; const lee = async (h = moda.h) => (await pide(u + "?full=1", { h })).d;
    const vs = (await lee()).variants ?? [];
    const precio = await P(u, { sale: vs.map((v, i) => ({ variant_id: v.id, price: 10, stock: i ? 2 : 5 })) }, moda.h);
    return { n, id, u, lee, vs, precio, va: vs.find((v) => v.title === a.name), vb: vs.find((v) => v.title === b.name) };
  };
  const enTienda = async (id) => (await pide(`${L}/store/products?id=${id}&region_id=${region}`)).d.products?.length ?? 0;
  const enCatalogo = async (texto) => (await pide(`${L}/store/agestyles/catalog?region_id=${region}&q=${encodeURIComponent(texto)}&literal=1`)).d.products?.length ?? 0;
  const estado = (id) => sql(`select status, coalesce(metadata->>'agestyles_archived_at','') from product where id='${id}' and deleted_at is null`).split("|");
  const nombre = "Pulóver ficha " + X; const p = await crea(nombre);
  if (!ok("se crea con dos tallas, precio y unidades", p.n.s === 201 && p.precio.s === 200, [p.n, p.precio])) return;

  // C1: la talla se corrige de verdad.
  const t1 = await P(p.u, { variants: { update: [{ id: p.va.id, title: c.name }] } }, moda.h); ok("no deja renombrar una talla", t1.s === 400 && /Cambiar talla/.test(t1.d.message ?? ""), t1);
  const t2 = await P(p.u, { variants: { update: [{ id: p.va.id, options: { [l.name]: b.name } }] } }, moda.h); ok("no deja repetir una talla", t2.s === 400 && /Ya hay una variante/.test(t2.d.message ?? ""), t2);
  const dosVeces = await Promise.all([1, 2].map(() => P(p.u, { variants: { update: [{ id: p.va.id, options: { [l.name]: c.name } }] } }, moda.h))); ok("cambia la talla, también con doble toque", dosVeces.every((r) => r.s === 200), dosVeces);
  const f = await p.lee(); const cambiada = f.variants.find((v) => v.id === p.va.id), venta = f.sale.find((s) => s.variant_id === p.va.id);
  ok("título y opción dicen lo mismo", cambiada.title === c.name && cambiada.options[l.name] === c.name, cambiada); ok("conserva precio y unidades", venta.price === 10 && venta.available === 5, venta);
  const valores = ((await pide(`${L}/store/products?id=${p.id}&region_id=${region}`)).d.products[0]?.options ?? []).flatMap((o) => o.values.map((v) => v.value)); ok("la Tienda ofrece la nueva y no la vieja", valores.includes(c.name) && !valores.includes(a.name), valores);

  // C4 y C16.
  const otra = cats.find((x) => x.id !== cats[0].id); const cat = await P(p.u, { category_id: otra.id }, moda.h); ok("cambia la categoría", cat.s === 200 && (await p.lee()).category?.id === otra.id, cat);
  ok("una categoría que no existe se rechaza", (await P(p.u, { category_id: "pcat_no" }, moda.h)).s === 400);
  const cos = await P(p.u, { costs: [{ variant_id: p.va.id, amount: 4.5 }] }, moda.h); ok("la dueña anota lo que costó", cos.s === 200 && (await p.lee()).costs?.[0]?.amount === 4.5, cos);
  const publico = JSON.stringify([(await pide(`${L}/store/products?id=${p.id}&region_id=${region}&fields=%2Bmetadata,%2Bvariants.metadata`)).d, (await pide(`${L}/store/offers?product_id=${p.id}&region_id=${region}`)).d]); ok("el costo no sale en rutas públicas", !/cost|"cents"/i.test(publico.replace(/shipping_cost/g, "")));
  const g = await p.lee(gestor.h); ok("quien no lleva la tienda no lo ve", !("costs" in g), Object.keys(g)); ok("ni lo escribe", (await P(p.u, { costs: [{ variant_id: p.va.id, amount: 1 }] }, gestor.h)).s === 403);

  // C3 y C12: retirar con pedido abierto, y retirar sin él.
  const oferta = (await ofertas(moda.id)).find((o) => o.variant_id === p.va.id); const compra1 = await compra(ana, [[oferta, 1]]);
  if (ok("ana compra una unidad", !!compra1.grupo, compra1.error ?? compra1.fin)) {
    const r = await P(p.u, { variants: { remove: [p.va.id] } }, moda.h); ok("con pedido abierto dice por qué no se retira", r.s >= 400 && /1 unidad en pedidos abiertos/.test(r.d.message ?? ""), r);
    const item = (await p.lee()).sale.find((s) => s.variant_id === p.va.id).stock_at?.inventory_item_id; const h = await pide(`${N}/vendor/agestyles/inventory-movements?inventory_item_id=${item}&with_orders=1`, { h: moda.h });
    ok("el historial de la pieza trae su pedido, sin datos del comprador", h.d.orders?.length === 1 && h.d.orders[0].quantity === 1 && !/ana|email/i.test(JSON.stringify(h.d.orders)), h.d.orders); ok("otra tienda no lo ve", !((await pide(`${N}/vendor/agestyles/inventory-movements?inventory_item_id=${item}&with_orders=1`, { h: bodega.h })).d.orders?.length));
    const ultimas = await P(p.u, { variants: { remove: [p.vb.id] } }, moda.h); ok("retira la otra talla", ultimas.s === 200, ultimas);
    ok("sus 2 unidades quedan como baja", sql(`select delta, quantity_after, reason from agestyles_inventory_movement where seller_id='${moda.id}' and type='baja' and title like '${nombre}%'`) === "-2|0|Variante retirada"); ok("y su oferta desaparece", !sql(`select id from offer where variant_id='${p.vb.id}' and deleted_at is null`));
    const ult = await P(p.u, { variants: { remove: [p.va.id] } }, moda.h); ok("la última no se retira", ult.s >= 400 && /última|pedidos abiertos/.test(ult.d.message ?? ""), ult);
    const borra = await P(p.u, { action: "delete" }, moda.h); ok("con un pedido no se elimina", borra.s >= 400, borra);
    // C2: ocultar con pedido abierto.
    const oc = await Promise.all([1, 2].map(() => P(p.u, { action: "hide" }, moda.h))); ok("se oculta, también con doble toque", oc.every((r) => r.s === 200) && estado(p.id)[0] === "draft", oc);
    ok("desaparece de la Tienda y del catálogo", (await enTienda(p.id)) === 0 && (await enCatalogo(nombre)) === 0); ok("la tienda lo sigue viendo", (await pide(p.u, { h: moda.h })).s === 200);
    const ord = pedidoDe(compra1.grupo, moda); ok("su pedido sigue", (await pide(`${N}/vendor/orders/${ord.id}?fields=id,status`, { h: moda.h })).d.order?.status === "pending");
    ok("se vuelve a publicar", (await P(p.u, { publish: true }, moda.h)).s === 200 && (await enTienda(p.id)) === 1 && (await enCatalogo(nombre)) === 1); ok("repetir publicar no falla", (await P(p.u, { publish: true }, moda.h)).s === 200);
    const can = await P(`${N}/vendor/agestyles/orders/${ord.id}/cancel`, {}, moda.h); ok("el pedido se puede cancelar", can.s === 200, can);
    const v = await P(p.u, { action: "delete" }, moda.h); ok("vendido alguna vez: propone archivar", v.s >= 400 && /Archívalo/.test(v.d.message ?? ""), v);
    ok("se archiva con fecha", (await P(p.u, { action: "archive" }, moda.h)).s === 200 && !!estado(p.id)[1], estado(p.id)); ok("la ficha lo dice", (await p.lee()).archived === true);
    ok("se recupera como borrador", (await P(p.u, { action: "unarchive" }, moda.h)).s === 200 && estado(p.id).join() === "draft,", estado(p.id));
  }

  // Eliminar y permisos.
  const q = await crea("Repetido " + X);
  ok("otra tienda no lo toca", (await P(q.u, { action: "delete" }, bodega.h)).s >= 400); ok("el gestor de pedidos tampoco", (await P(q.u, { action: "hide" }, gestor.h)).s >= 403); ok("solo lectura tampoco", (await P(q.u, { action: "archive" }, { ...lectura.h, "x-seller-id": moda.id })).s >= 401); ok("ni sin sesión", (await P(q.u, { action: "delete" }, {})).s === 401);
  ok("una acción no viaja con otros cambios", (await P(q.u, { action: "hide", title: "X" }, moda.h)).s === 400); ok("sigue publicado", estado(q.id)[0] === "published", estado(q.id));
  const del = await Promise.all([1, 2].map(() => P(q.u, { action: "delete" }, moda.h))); ok("lo que nunca se vendió se elimina una vez", del.filter((r) => r.s === 200).length === 1 && !sql(`select id from product where id='${q.id}' and deleted_at is null`), del);
  ok("quedan sus dos bajas", sql(`select sum(delta) from agestyles_inventory_movement where reason='Producto eliminado' and title like 'Repetido ${X}%'`) === "-7"); ok("y ya no está en la Tienda", (await enTienda(q.id)) === 0);
});

await bloque("42b. Primera entrada de una pieza sin nivel, y retirar una solicitud en revisión", async () => {
  await contacto(moda); const m = N + "/vendor/agestyles/inventory-movements", marca = () => "lab-" + Math.random().toString(36).slice(2, 12).padEnd(10, "0");
  const crea = async (t, titulo) => { const n = await P(N + "/vendor/agestyles/products", { title: titulo, description: "Lab", variants: [{ title: "Única" }] }, t.h); const id = n.d.product.id, u = `${N}/vendor/agestyles/products/${id}/changes`; return { id, u, v: (await pide(u, { h: t.h })).d.variants[0].id, lee: async () => (await pide(u, { h: t.h })).d }; };
  const niveles = (v) => sql(`select l.location_id, l.stocked_quantity from product_variant_inventory_item vi join inventory_level l on l.inventory_item_id=vi.inventory_item_id and l.deleted_at is null where vi.variant_id='${v}' and vi.deleted_at is null`);

  // Una variante sin artículo de inventario.
  const p = await crea(moda, "Sin artículo " + X); ok("la ficha dice que falta la primera entrada", (await p.lee()).sale[0].needs_entry === true, (await p.lee()).sale);
  const cuerpo = { first_entry: true, variant_id: p.v, quantity: 3, request_id: marca(), location_id: await almacenDe(moda) };
  ok("sin cantidad no se crea nada", (await P(m, { ...cuerpo, quantity: undefined }, moda.h)).s === 400 && !niveles(p.v)); ok("cero tampoco", (await P(m, { ...cuerpo, quantity: 0 }, moda.h)).s === 400);
  ok("otra tienda no puede", (await P(m, { ...cuerpo, request_id: marca() }, bodega.h)).s >= 400); ok("el gestor de pedidos tampoco", (await P(m, cuerpo, gestor.h)).s === 403); ok("ni solo lectura", (await P(m, cuerpo, { ...lectura.h, "x-seller-id": moda.id })).s >= 401); ok("ni sin sesión", (await P(m, cuerpo, {})).s === 401);
  ok("ni en el almacén de otra tienda", (await P(m, { ...cuerpo, location_id: await almacenDe(bodega) }, moda.h)).s === 404 && !niveles(p.v));
  const dos = await Promise.all([1, 2].map(() => P(m, cuerpo, moda.h))); ok("se registra, también con doble toque", dos.every((r) => r.s === 201) && dos[0].d.inventory_movement.id === dos[1].d.inventory_movement.id, dos);
  ok("tres unidades y un solo artículo", niveles(p.v).split("\n").length === 1 && niveles(p.v).endsWith("|3"), niveles(p.v));
  ok("queda un alta de 0 a 3 con quien la hizo", sql(`select type, quantity_before, quantity_after, actor_email is not null from agestyles_inventory_movement where request_id='${cuerpo.request_id}'`) === "alta|0|3|t");
  const otra = await P(m, { ...cuerpo, quantity: 8, request_id: marca() }, moda.h); ok("otro intento con otra cantidad no suma", otra.s >= 400 && /ya tiene existencias/.test(otra.d.message ?? "") && niveles(p.v).endsWith("|3"), otra);
  const pr = await P(p.u, { sale: [{ variant_id: p.v, price: 9 }] }, moda.h); const f = (await p.lee()).sale[0]; ok("después se le pone precio y conserva las unidades", pr.s === 200 && f.price === 9 && f.available === 3 && f.needs_entry === false, [pr, f]);
  ok("y se puede vender", (await P(p.u, { publish: true }, moda.h)).s <= 403 && !!(await ofertas(moda.id)).find((o) => o.variant_id === p.v && o.inventory_quantity === 3));

  // Como las 71 de la tienda oficial: el artículo existe y su nivel no.
  const q = await crea(moda, "Sin nivel " + X); await P(q.u, { sale: [{ variant_id: q.v, price: 7 }] }, moda.h); const item = sql(`select inventory_item_id from product_variant_inventory_item where variant_id='${q.v}' and deleted_at is null`); sql(`delete from inventory_level where inventory_item_id='${item}'`);
  ok("la ficha lo reconoce", (await q.lee()).sale[0].needs_entry === true); const r = await P(m, { first_entry: true, inventory_item_id: item, quantity: 5, request_id: marca() }, moda.h);
  if (sql(`select count(*) from stock_location_stock_location_seller_seller where seller_id='${moda.id}' and deleted_at is null`) === "1") ok("con un almacén va directo", r.s === 201 && niveles(q.v).endsWith("|5"), r); else ok("con varios pide elegir", r.s === 400 && /Elige el almacén/.test(r.d.message ?? ""), r);
  ok("otra tienda no toca ese artículo", (await P(m, { first_entry: true, inventory_item_id: item, quantity: 5, request_id: marca() }, bodega.h)).s === 404);

  // C6: por la ruta de Mercur, como hacía el CSV, el cambio espera revisión aunque lo mande la dueña.
  const nombre = (await pide(`${N}/vendor/products/${p.id}?fields=id,title`, { h: moda.h })).d.product.title;
  const manda = () => P(`${N}/vendor/products/${p.id}`, { title: "Otro nombre " + X }, moda.h); const s1 = await manda(); if (!ok("su cambio espera revisión", s1.s < 300 && (await p.lee()).pending === true, s1)) return;
  const pre = await P(p.u, { sale: [{ variant_id: p.v, price: 11 }] }, moda.h); ok("mientras tanto se cambia el precio", pre.s === 200 && (await p.lee()).sale[0].price === 11 && (await p.lee()).pending === true, pre);
  const baja = await P(m, { inventory_item_id: (await p.lee()).sale[0].stock_at?.inventory_item_id ?? sql(`select inventory_item_id from product_variant_inventory_item where variant_id='${p.v}' and deleted_at is null`), location_id: cuerpo.location_id, type: "alta", quantity: 1 }, moda.h); ok("y las existencias", baja.s === 201, baja);
  ok("otra tienda no retira la solicitud", (await P(p.u, { action: "withdraw_request" }, bodega.h)).s >= 400 && (await p.lee()).pending === true); ok("ni solo lectura", (await P(p.u, { action: "withdraw_request" }, { ...lectura.h, "x-seller-id": moda.id })).s >= 401);
  const ret = await Promise.all([1, 2].map(() => P(p.u, { action: "withdraw_request" }, moda.h))); ok("la tienda la retira una vez", ret.every((x) => x.s === 200) && ret.filter((x) => x.d.withdrawn).length === 1, ret);
  ok("la ficha queda como estaba y sin revisión", (await p.lee()).pending === false && (await pide(`${N}/vendor/products/${p.id}?fields=id,title`, { h: moda.h })).d.product.title === nombre); ok("puede mandar otra", (await manda()).s < 300 && (await p.lee()).pending === true); await P(p.u, { action: "withdraw_request" }, moda.h);
});

await bloque("43. Crear con tallas y colores, cambiar varios, precios en CUP y cupones", async () => {
  await contacto(moda);
  const u = N + "/vendor/agestyles/products", cambios = (id) => `${u}/${id}/changes`; const lee = async (id) => (await pide(cambios(id) + "?full=1", { h: moda.h })).d;
  const listas = async () => (await pide(N + "/vendor/product-attributes?limit=200&fields=id,name,is_variant_axis,product_id,metadata,*values", { h: moda.h })).d.product_attributes ?? [];
  const deTallas = (l) => l.find((x) => x.is_variant_axis && !x.product_id && x.metadata?.agestyles_codifier === "size" && x.values?.length >= 2);
  let l = deTallas(await listas());
  if (!l) { await P(A + "/admin/product-attributes", { name: "Talla de alta " + X, handle: "talla-alta-" + X.toLowerCase(), type: "multi_select", is_variant_axis: true, is_filterable: true, metadata: { agestyles_codifier: "size", size_type: "alta" }, values: ["S", "M", "L"].map((name, rank) => ({ name, rank })) }, admin); l = deTallas(await listas()); }
  if (!ok("hay una lista de tallas", !!l)) return; const [a, b] = l.values;

  // C7: colores.
  const col = await pide(N + "/vendor/agestyles/colors", { h: moda.h }); if (!ok("la lista de colores se ofrece en español", col.s === 200 && col.d.colors.includes("Azul") && !col.d.colors.includes("Black"), col)) return;
  ok("sin sesión no se ofrece", (await pide(N + "/vendor/agestyles/colors")).s === 401); ok("solo lectura tampoco", (await pide(N + "/vendor/agestyles/colors", { h: lectura.h })).s === 403);
  const color = col.d.name, nombre = "Blusa alta " + X;
  const v = (t, c) => ({ title: `${t.name} / ${c}`, options: { [l.name]: t.name, [color]: c }, sku: `ALTA-${X}-${t.name}-${c}`.toUpperCase() });
  const cuerpo = { request_id: `lab-${X}-colores`, title: nombre, description: "Lab", attributes: [{ id: l.id, value_ids: [a.id, b.id] }], colors: ["Azul", "Rojo"], variants: [v(a, "Azul"), v(a, "Rojo"), v(b, "Azul")], sales: [{ title: `${a.name} / Azul`, price: 10, stock: 3 }, { title: `${a.name} / Rojo`, price: 11 }, { title: `${b.name} / Azul`, price: 12, stock: 2 }] };
  // C5 y C15: doble toque y repetición, con precio y unidades.
  let dos = await Promise.all([1, 2].map(() => P(u, cuerpo, moda.h))); while (dos.some((r) => r.d.pending_sales)) dos = [await P(u, cuerpo, moda.h)];
  const id = dos[0].d.product?.id; if (!ok("el doble toque crea un solo producto", dos.every((r) => r.s === 201 && r.d.product.id === id) && sql(`select count(*) from product where title='${nombre}' and deleted_at is null`) === "1", dos)) return;
  const f = await lee(id); const vs = f.variants ?? []; const de = (t) => f.sale.find((s) => s.variant_id === vs.find((x) => x.title === t)?.id);
  ok("solo están las tres combinaciones elegidas", vs.length === 3, vs); ok("cada una con su precio y sus unidades", de(`${a.name} / Azul`)?.price === 10 && de(`${a.name} / Azul`)?.available === 3 && de(`${b.name} / Azul`)?.price === 12 && de(`${b.name} / Azul`)?.available === 2, f.sale);
  ok("las unidades están en Movimientos una vez", sql(`select count(*), sum(delta) from agestyles_inventory_movement where seller_id='${moda.id}' and type='alta' and title like '${nombre}%'`) === "2|5");
  const pub = (await pide(`${L}/store/products?id=${id}&region_id=${region}`)).d.products?.[0]; const ops = Object.fromEntries((pub?.options ?? []).map((o) => [o.title, o.values.map((x) => x.value).sort().join()])); ok("la Tienda ofrece talla y color", ops[color] === "Azul,Rojo" && ops[l.name]?.split(",").length === 2, ops);
  ok("el catálogo filtra por el color", (await pide(`${L}/store/agestyles/catalog?region_id=${region}&color=Azul&q=${encodeURIComponent(nombre)}&literal=1`)).d.products?.length === 1);
  const rep = await P(u, { ...cuerpo, title: "Otro " + X }, moda.h); ok("repetir con otros datos avisa de que ya existía", rep.d.repeated === true && rep.d.product.id === id, rep);
  const mal = { ...cuerpo, request_id: `lab-${X}-mal`, title: "Mal " + X };
  ok("un color que no está en la lista se rechaza", (await P(u, { ...mal, colors: ["Azul", "Ocre raro"] }, moda.h)).s === 400); const sk = await P(u, mal, moda.h); ok("un SKU usado se dice", sk.s === 400 && /SKU/.test(sk.d.message ?? ""), sk);
  ok("un precio sin variante se rechaza", (await P(u, { ...mal, variants: [{ title: "Única" }], attributes: [], colors: [], sales: [{ title: "XXL", price: 1 }] }, moda.h)).s === 400);
  ok("solo lectura no crea", (await P(u, mal, lectura.h)).s === 403); ok("ni sin sesión", (await P(u, mal, {})).s === 401); ok("no quedó nada a medias", sql(`select count(*) from product where title='Mal ${X}' and deleted_at is null`) === "0");
  const lc = (await listas()).filter((x) => !x.product_id && /^colou?r$/i.test(x.name)); ok("hay una sola lista de colores", lc.length === 1, lc.map((x) => x.name));

  // C6 y C8: precio final, dos veces, y sin quedar en revisión.
  const va = vs.find((x) => x.title === `${a.name} / Azul`).id; const sube = await Promise.all([1, 2].map(() => P(cambios(id), { title: nombre + " B", sale: [{ variant_id: va, price: 11 }] }, moda.h))); const g = await lee(id);
  ok("corregir se aplica al momento y repetirlo no sube dos veces", sube.every((r) => r.s === 200) && g.pending === false && g.sale.find((s) => s.variant_id === va).price === 11, [sube, g.sale]);
  const lista = (await pide(N + "/vendor/products?limit=100&fields=id,created_at,metadata,status,variants.options.value,variants.options.option.title", { h: moda.h })).d.products?.find((p) => p.id === id); ok("la lista trae fecha y opciones", !!lista?.created_at && lista.variants[0].options?.length === 2, lista);

  // C9: precios en CUP de una vez.
  const cu = N + "/vendor/agestyles/cup-prices"; const filas = (await pide(cu, { h: moda.h })).d.offers.filter((o) => o.product_id === id); ok("los precios en CUP van por producto", filas.length === 3 && "thumbnail" in filas[0], filas);
  const c1 = await P(cu, { prices: filas.map((o, i) => ({ offer_id: o.offer_id, cup_price: 5000 + i })) }, moda.h); ok("se guardan todos juntos", c1.s === 200 && filas.every((o, i) => c1.d.offers.find((x) => x.offer_id === o.offer_id).cup_price === 5000 + i), c1.s);
  const ajena = (await ofertas(bodega.id))[0].id; ok("con uno ajeno no se guarda ninguno", (await P(cu, { prices: [{ offer_id: filas[0].offer_id, cup_price: 1 }, { offer_id: ajena, cup_price: 1 }] }, moda.h)).s >= 400 && (await pide(cu, { h: moda.h })).d.offers.find((x) => x.offer_id === filas[0].offer_id).cup_price === 5000);
  const c2 = await P(cu, { offer_id: filas[0].offer_id, cup_price: null }, moda.h); ok("la app anterior sigue pudiendo guardar uno", c2.s === 200 && c2.d.offers.find((x) => x.offer_id === filas[1].offer_id).cup_price === 5001); ok("el gestor no los cambia", (await P(cu, { prices: [{ offer_id: filas[1].offer_id, cup_price: 1 }] }, gestor.h)).s >= 400);
  await P(cu, { prices: filas.map((o) => ({ offer_id: o.offer_id, cup_price: null })) }, moda.h);

  // C19: cupones.
  const q = N + "/vendor/agestyles/coupons", code = "ALTA" + X; const cupon = async () => (await pide(q, { h: moda.h })).d.coupons.find((x) => x.code === code);
  const otro = (await ofertas(moda.id)).find((o) => o.product_id !== id && o.inventory_quantity > 0), mio = (await ofertas(moda.id)).find((o) => o.variant_id === va);
  const cr = await Promise.all([1, 2].map(() => P(q, { code, kind: "percent", value: 10, product_ids: [id] }, moda.h))); ok("el doble toque crea un cupón", cr.filter((r) => r.s === 200).length === 1 && !!(await cupon()), cr);
  const carro = async (o) => { const c = (await P(L + "/store/carts", { region_id: region }, luis.h)).d.cart; await P(`${L}/store/carts/${c.id}/line-items`, { offer_id: o.id, quantity: 1 }, luis.h); const r = await P(L + "/store/agestyles/cart-coupon", { cart_id: c.id, code }, luis.h); return { r, d: (await pide(`${L}/store/carts/${c.id}?fields=id,discount_total`, { h: luis.h })).d.cart?.discount_total }; };
  const no = await carro(otro); ok("no vale para otros productos", no.r.s === 400 && /algunos productos/.test(no.r.d.message ?? ""), no); const si = await carro(mio); ok("vale para el elegido", si.r.s === 200 && Math.abs(si.d - 1.1) < 0.02, si);
  const ed = await P(q, { action: "edit", code, value: "20", max_uses: 3, ends_at: "2027-12-31", product_ids: [id] }, moda.h); ok("se edita", ed.s === 200 && (await cupon()).value === 20 && (await cupon()).max_uses === 3, ed); const si2 = await carro(mio); ok("y descuenta lo nuevo", Math.abs(si2.d - 2.2) < 0.02, si2);
  ok("el gestor no lo toca", (await P(q, { action: "delete", code }, gestor.h)).s >= 400); ok("otra tienda tampoco", (await P(q, { action: "delete", code }, bodega.h)).s === 404); ok("una acción inventada se rechaza", (await P(q, { action: "constructor", code }, moda.h)).s === 400);
  // Sin máximo de usos Medusa no los cuenta: se cuentan los pedidos.
  await P(q, { action: "edit", code, max_uses: "" }, moda.h); const comp = await compra(ana, [[mio, 1]], { cupon: code }); if (ok("se compra con él", !!comp.grupo, comp.error ?? comp.fin)) {
    ok("cuenta su uso aunque no tenga máximo", (await cupon()).used === 1, await cupon()); const bo = await P(q, { action: "delete", code }, moda.h); ok("usado no se elimina", bo.s === 400 && /Archívalo/.test(bo.d.message ?? ""), bo);
    ok("se archiva y deja de descontar", (await P(q, { action: "archive", code }, moda.h)).s === 200 && (await carro(mio)).r.s === 400); ok("vuelve en pausa", (await P(q, { action: "unarchive", code }, moda.h)).s === 200 && (await cupon()).active === false && !(await cupon()).archived); }
  const nv = "NUEVO" + X; await P(q, { code: nv, kind: "fixed", value: 1 }, moda.h); const el = await Promise.all([1, 2].map(() => P(q, { action: "delete", code: nv }, moda.h))); ok("sin usos se elimina", el.some((r) => r.s === 200) && !(await pide(q, { h: moda.h })).d.coupons.some((x) => x.code === nv), el); ok("y el código queda libre", (await P(q, { code: nv, kind: "fixed", value: 1 }, moda.h)).s === 200);
});

await bloque("44. Pedidos en Negocio: buscar, cobrar, anular, volver atrás, cambiar y cancelar", async () => {
  const V = N + "/vendor/agestyles/orders";
  const lista = async (q = "", t = moda) => (await pide(`${V}?${q}`, { h: t.h })).d;
  const detalle = async (id) => (await pide(`${N}/vendor/orders/${id}?fields=id,display_id,status,total,metadata,items.id,items.quantity,fulfillments.id,fulfillments.packed_at,fulfillments.shipped_at,fulfillments.canceled_at,shipping_address.*`, { h: moda.h })).d.order;
  const cobro = async (id) => (await pide(`${N}/vendor/agestyles/order-payments?order_id=${id}`, { h: moda.h })).d.order_payments[0];
  const loc = await almacenDe(moda);
  const nuevo = async (n = 2) => { const c = await compra(ana, [[vm, n]]); if (c.error) throw new Error(JSON.stringify(c.error.d)); return pedidoDe(c.grupo, moda); };
  const p = await nuevo(2), u = `${V}/${p.id}`;

  // Lista, contadores y permisos
  const antes = await lista(); const suma = Object.values(antes.stages ?? {}).reduce((a, b) => a + b, 0);
  ok("los contadores suman todos los pedidos, no la página", antes.count === suma && antes.orders.length <= 20, antes);
  ok("cuadra con la base", antes.count === Number(sql(`select count(*) from order_order_seller_seller l join "order" o on o.id=l.order_id where l.seller_id='${moda.id}' and l.deleted_at is null and o.deleted_at is null and o.is_draft_order=false and o.status<>'draft'`)));
  ok("busca por número", (await lista(`q=%23${p.display_id}`)).orders?.[0]?.id === p.id);
  ok("busca por nombre sin acentos ni mayúsculas", (await lista("q=ANA%20PRU")).orders?.some((o) => o.id === p.id));
  ok("busca por teléfono", (await lista("q=5123%204567")).orders?.some((o) => o.id === p.id));
  const e = (await lista(`q=${p.display_id}&stage=to_prepare&payment=to_collect`)).orders?.[0];
  ok("la tarjeta trae nombre y artículos", e?.buyer_name === "Ana Prueba" && e.items?.[0]?.title, e);
  const hoy = new Date().toLocaleDateString("sv-SE", { timeZone: "America/Havana" });
  ok("filtra por hoy en hora de La Habana", (await lista(`from=${hoy}&to=${hoy}&q=${p.display_id}`)).count === 1);
  ok("rechaza etapa y fecha imposibles", (await pide(`${V}?stage=x`, { h: moda.h })).s === 400 && (await pide(`${V}?from=2026-02-30`, { h: moda.h })).s === 400);
  ok("otra tienda no lo encuentra", (await lista(`q=%23${p.display_id}`, bodega)).orders?.every((o) => o.id !== p.id));
  ok("sin sesión, 401", (await pide(V)).s === 401);
  ok("solo lectura ve la lista pero no exporta", (await pide(V, { h: lectura.h })).s === 200 && (await pide(`${V}/export`, { h: lectura.h })).s === 403);
  const csv = await pide(`${V}/export?q=%23${p.display_id}`, { h: moda.h });
  ok("exporta con el mismo filtro", csv.s === 200 && String(csv.d).trim().split("\r\n").length === 2 && /Ana Prueba/.test(csv.d), csv.d);
  const r1 = (await pide(`${V}/summary`, { h: moda.h })).d.summary;
  ok("el resumen coincide con los filtros", r1?.to_prepare === (await lista("stage=to_prepare")).count && r1.to_collect === (await lista("payment=to_collect")).count, r1);

  // Nota y dirección
  ok("guarda la nota interna", (await P(`${u}/note`, { note: "Llamar antes" }, moda.h)).d.note?.note === "Llamar antes");
  ok("la nota no llega al comprador", !JSON.stringify((await pide(`${L}/store/orders/${p.id}?fields=*`, { h: ana.h })).d).includes("Llamar antes"));
  ok("otra tienda no la lee ni la cambia", (await pide(`${u}/note`, { h: bodega.h })).d.note === null && (await P(`${u}/note`, { note: "x" }, bodega.h)).s === 404);
  const d2 = { ...dir, phone: "5333 4445", address_1: "Calle 15 #7" };
  ok("corrige la dirección", (await P(`${u}/address`, d2, moda.h)).d.changed === true && (await detalle(p.id)).shipping_address.address_1 === "Calle 15 #7");
  ok("repetirla no cambia nada", (await P(`${u}/address`, d2, moda.h)).d.changed === false);
  ok("teléfono inválido, 400; otra tienda, 404", (await P(`${u}/address`, { ...d2, phone: "12" }, moda.h)).s === 400 && (await P(`${u}/address`, d2, bodega.h)).s === 404);

  // Quitar artículos, con doble toque
  const linea = (await detalle(p.id)).items[0], s0 = stock(vm.sku), total0 = (await detalle(p.id)).total;
  const quita = () => P(`${u}/items`, { items: [{ id: linea.id, quantity: 1 }] }, moda.h);
  const dos = await Promise.all([quita(), quita()]);
  ok("quitar una unidad dos veces a la vez la quita una sola", dos.filter((r) => r.d.changed === true).length === 1 && dos.every((r) => r.s === 200), dos);
  const s1 = stock(vm.sku), o1 = await detalle(p.id);
  ok("libera solo esa reserva", s1.reservado === s0.reservado - 1 && s1.fisico === s0.fisico, { s0, s1 });
  ok("el pedido queda con 1 y menos total", o1.items[0].quantity === 1 && o1.total < total0, o1);
  ok("la lista dice el total nuevo", (await lista(`q=%23${p.display_id}`)).orders[0].total === o1.total);
  ok("no deja vaciarlo ni añadir", (await P(`${u}/items`, { items: [{ id: linea.id, quantity: 0 }] }, moda.h)).s === 400 && (await P(`${u}/items`, { items: [{ id: linea.id, quantity: 5 }] }, moda.h)).s === 400);
  ok("otra tienda no puede", (await P(`${u}/items`, { items: [{ id: linea.id, quantity: 0 }] }, bodega.h)).s === 404);

  // Comprobante: la tienda lo ve, lo rechaza y el comprador reenvía
  const pago = (ref) => P(`${L}/store/orders/${p.id}/manual-payments`, { amount: o1.total, currency_code: "usd", method: "transfer", reference: ref, seller_id: moda.id }, ana.h);
  const m1 = (await pago("TRX-251")).d.manual_payment, R = `${N}/vendor/agestyles/order-payments/${m1?.id}`;
  ok("la tienda ve referencia, método e importe", (await cobro(p.id))?.payment?.reference === "TRX-251" && (await cobro(p.id)).payment.amount === o1.total);
  ok("con comprobante pendiente no se quita nada", [400, 403].includes((await quita()).s));
  ok("rechazar pide motivo; otra tienda, 404", (await P(`${R}/reject`, {}, moda.h)).s === 400 && (await P(`${R}/reject`, { reason: "No llegó" }, bodega.h)).s === 404);
  const rj = await Promise.all([P(`${R}/reject`, { reason: "No llegó" }, moda.h), P(`${R}/reject`, { reason: "No llegó" }, moda.h)]);
  ok("rechaza una vez aunque se pulse dos", rj.filter((r) => r.d.changed).length === 1, rj);
  ok("queda el motivo y quién", (await cobro(p.id)).rejected?.reason === "No llegó" && !!(await cobro(p.id)).rejected.by);
  ok("el comprador puede reenviarlo", (await pago("TRX-252")).s === 201);
  ok("la tienda confirma el mismo pago", (await P(`${u}/collect`, { method: "transfer" }, moda.h)).d.changed === true && (await cobro(p.id)).payment.reference === "TRX-252");

  // Anular el cobro y cancelar con motivo
  ok("cobrado no se cancela", (await P(`${u}/cancel`, {}, moda.h)).s === 400);
  ok("anular pide motivo; otra tienda, 404; sin sesión, 401", (await P(`${u}/void-payment`, {}, moda.h)).s === 400 && (await P(`${u}/void-payment`, { reason: "prueba" }, bodega.h)).s === 404 && (await P(`${u}/void-payment`, { reason: "prueba" })).s === 401);
  const vo = await Promise.all([1, 2].map(() => P(`${u}/void-payment`, { reason: "El cliente se arrepintió" }, moda.h)));
  ok("anula una sola vez", vo.every((r) => r.s === 200) && vo.filter((r) => r.d.changed).length === 1, vo);
  ok("el cobro sigue guardado con quién lo anuló", sql(`select status||'|'||(voided_by is not null)||'|'||(reviewed_by is not null) from agestyles_manual_payment where order_id='${p.id}' and reference='TRX-252'`) === "rejected|true|true");

  // Etapas: adelante, atrás y otra vez adelante
  const F = `${u}/fulfillments`, s2 = stock(vm.sku);
  await P(F, { action: "start", location_id: loc, items: [{ id: linea.id, quantity: 1 }] }, moda.h);
  const f = (await detalle(p.id)).fulfillments.find((x) => !x.canceled_at).id;
  await P(F, { action: "ready", fulfillment_id: f }, moda.h); await P(F, { action: "dispatch", fulfillment_id: f }, moda.h);
  ok("sale en «Por entregar»", (await lista(`q=%23${p.display_id}&stage=to_deliver`)).count === 1);
  const atras = (from, h = moda.h) => P(F, { action: "back", fulfillment_id: f, from }, h);
  const at = await Promise.all([atras("dispatched"), atras("dispatched")]);
  ok("volver atrás dos veces a la vez retrocede una etapa", at.filter((r) => r.d.changed).length === 1 && at.every((r) => r.d.stage === "ready"), at);
  ok("se puede volver a despachar", (await P(F, { action: "dispatch", fulfillment_id: f }, moda.h)).s === 200);
  ok("otra tienda no retrocede", (await atras("dispatched", bodega.h)).s === 404);
  await atras("dispatched"); await atras("ready");
  ok("deshacer la preparación devuelve las unidades y la reserva", (await atras("preparing")).d.stage === "pending" && JSON.stringify(stock(vm.sku)) === JSON.stringify(s2), { s2, ahora: stock(vm.sku) });
  const c = await P(`${u}/cancel`, { reason: "No queda esa pieza" }, moda.h);
  ok("cancela con motivo", c.d.changed === true && (await detalle(p.id)).metadata?.agestyles_cancellation?.reason === "No queda esa pieza", c);
  ok("libera la última unidad", stock(vm.sku).reservado === s2.reservado - 1);

  // Entregado: la tienda ya no retrocede, y sin cobrar sigue en «Por cobrar»
  const q = await nuevo(1), lq = (await detalle(q.id)).items[0].id;
  await avanza(moda, q.id, [{ id: lq, quantity: 1 }], loc);
  const fq = (await detalle(q.id)).fulfillments[0].id;
  ok("entregado, la tienda no puede volver atrás", (await P(`${V}/${q.id}/fulfillments`, { action: "back", fulfillment_id: fq, from: "delivered" }, moda.h)).s === 403);
  ok("lo entregado sin cobrar sigue en «Por cobrar»", (await lista(`q=%23${q.display_id}&payment=to_collect&stage=delivered`)).count === 1);
  await espera(4);
  const avisos = (await pide(`${N}/vendor/agestyles/notifications?limit=50`, { h: moda.h })).d.notifications ?? [];
  ok("el aviso lleva número, nombre e importe", avisos.some((a) => a.body.includes(`Pedido #${q.display_id} · Ana Prueba · `)), avisos.slice(0, 3));
});

await bloque("45. Ventas manuales, clientes, gestores y Análisis", async () => {
  const V = N + "/vendor/agestyles", ventas = V + "/agent-sales", manual = V + "/manual-sales", gente = V + "/customers";
  const intento = (x) => `lab-${x}-${Date.now().toString(36)}`;
  const loc = await almacenDe(moda), tel = `5${String(Date.now()).slice(-7)}`, clave = `53${tel}`;
  const venta = (mas = {}) => ({ location_id: loc, payment_method: "cash", lines: [{ offer_id: vm.id, quantity: 1, unit_price: 10 }], request_id: intento("venta"), ...mas });
  const resumen = async () => (await pide(V + "/sales-summary", { h: moda.h })).d;
  const hoy = new Date().toLocaleDateString("sv-SE", { timeZone: "America/Havana" });
  const analisis = async (q) => (await pide(`${V}/analytics?${q}`, { h: moda.h })).d;

  // Venta con cliente nuevo, y anularla con sus unidades
  const antes = stock(vm.sku), r0 = await resumen();
  const v = await P(ventas, venta({ customer: { name: "rosa", phone: tel } }), moda.h); const id = v.d.agent_sale?.id;
  if (!ok("registra la venta con un cliente nuevo", v.s === 201 && !!id, v)) return;
  const r1 = await resumen();
  ok("Hoy suma la venta, ya cobrada", Math.abs(r1.today.amount - r0.today.amount - 10) < 0.01 && Math.abs(r1.today.collected - r0.today.collected - 10) < 0.01 && r1.today.count === r0.today.count + 1, { r0, r1 });
  const f = await pide(`${gente}/${clave}`, { h: moda.h });
  ok("sale en la ficha del cliente", f.s === 200 && f.d.customer.name === "rosa" && f.d.customer.orders === 1 && f.d.customer.spent === 10 && f.d.manual_sales[0].id === id, f);
  ok("el catálogo de ventas trae los clientes", (await pide(`${ventas}?view=catalog`, { h: moda.h })).d.customers?.some((c) => c.key === clave));
  const d = await pide(`${manual}/${id}`, { h: moda.h });
  ok("la venta se abre con su cliente", d.s === 200 && d.d.manual_sale.customer?.name === "rosa" && d.d.manual_sale.can_cancel === true, d);
  ok("y sale en la lista", (await pide(`${manual}?limit=5`, { h: moda.h })).d.manual_sales?.some((s) => s.id === id));
  ok("otra tienda no la ve ni la anula", (await pide(`${manual}/${id}`, { h: bodega.h })).s === 404 && (await P(`${manual}/${id}/cancel`, {}, bodega.h)).s === 404);
  ok("solo lectura y sin sesión, no", (await P(`${manual}/${id}/cancel`, {}, lectura.h)).s >= 400 && (await P(`${manual}/${id}/cancel`, {})).s === 401);
  ok("el gestor no anula", (await P(`${manual}/${id}/cancel`, {}, gestor.h)).s === 403);
  const [a1, a2] = await Promise.all([P(`${manual}/${id}/cancel`, { note: "se arrepintió" }, moda.h), P(`${manual}/${id}/cancel`, { note: "se arrepintió" }, moda.h)]);
  ok("anular dos veces a la vez responde bien", a1.s === 200 && a2.s === 200 && a1.d.manual_sale.restocked === true, [a1, a2]);
  ok("las unidades vuelven una sola vez", stock(vm.sku).fisico === antes.fisico, { antes, ahora: stock(vm.sku) });
  ok("queda un movimiento de alta", sql(`select count(*) from agestyles_inventory_movement where request_id like '${id}:%' and type='alta' and actor_id is not null`) === "1");
  ok("Hoy vuelve a lo de antes", Math.abs((await resumen()).today.amount - r0.today.amount) < 0.01);
  const s2 = (await P(ventas, venta({ customer: { key: clave } }), moda.h)).d.agent_sale?.id;
  const n2 = await P(`${manual}/${s2}/cancel`, { restock: false }, moda.h);
  ok("sin devolver, las unidades no vuelven", n2.d.manual_sale?.restocked === false && stock(vm.sku).fisico === antes.fisico - 1, n2);
  // Venta anterior al cambio, sin almacén guardado
  const s3 = (await P(ventas, venta(), moda.h)).d.agent_sale?.id;
  sql(`update agestyles_agent_sale set lines = (select jsonb_agg(l - 'location_id') from jsonb_array_elements(lines) l) where id='${s3}'`);
  const n3 = await P(`${manual}/${s3}/cancel`, {}, moda.h);
  ok("una venta antigua encuentra su almacén", n3.s === 200 && stock(vm.sku).fisico === antes.fisico - 1, n3);

  // Clientes: corregir y borrar
  const s4 = (await P(ventas, venta({ customer: { key: clave } }), moda.h)).d.agent_sale?.id;
  const otro = `53${Number(tel) - 1}`;
  ok("corrige el nombre", (await P(`${gente}/${clave}`, { name: "Rosa" }, moda.h)).d.customer?.name === "Rosa");
  const cambio = await P(`${gente}/${clave}`, { name: "Rosa", phone: otro }, moda.h);
  ok("corrige el teléfono y sus ventas la siguen", cambio.d.customer?.key === otro && cambio.d.manual_sales?.some((s) => s.id === s4), cambio);
  ok("otra tienda no la toca", (await pide(`${gente}/${otro}`, { method: "DELETE", h: bodega.h })).s === 404);
  ok("solo lectura no la borra", (await pide(`${gente}/${otro}`, { method: "DELETE", h: { ...lectura.h, "x-seller-id": moda.id } })).s >= 400);
  const online = (await pide(`${gente}?q=51234567`, { h: moda.h })).d.customers?.find((c) => !c.by_hand);
  if (online) ok("quien viene de sus pedidos no se borra", (await pide(`${gente}/${online.key}`, { method: "DELETE", h: moda.h })).s === 400);
  ok("borra el cliente", (await pide(`${gente}/${otro}`, { method: "DELETE", h: moda.h })).s === 200 && (await pide(`${gente}/${otro}`, { h: moda.h })).s === 404);
  ok("su venta sigue, sin cliente", (await pide(`${manual}/${s4}`, { h: moda.h })).d.manual_sale?.customer === null);
  await P(`${manual}/${s4}/cancel`, {}, moda.h);

  // Gestores: saldo y pago
  const ag = (await pide(V + "/sales-agents", { h: moda.h })).d.sales_agents?.find((x) => x.code === "DEMOMODA");
  await P(V + "/commission-rules", { kind: "percent", value: 10 }, moda.h);
  const sg = await P(ventas, venta({ agent_id: ag.id, lines: [{ offer_id: vm.id, quantity: 1, unit_price: 50 }] }), moda.h);
  const saldo = async () => (await pide(V + "/commissions/balances", { h: moda.h })).d.balances?.find((b) => b.agent_id === ag.id);
  const b0 = await saldo(); ok("la tienda ve el saldo del gestor", sg.s === 201 && b0?.available > 0, { sg, b0 });
  ok("el gestor y otra tienda no", (await pide(V + "/commissions/balances", { h: gestor.h })).s === 403 && !(await pide(V + "/commissions/balances", { h: bodega.h })).d.balances?.some((b) => b.agent_id === ag.id));
  const pago = { agent_id: ag.id, amount: 1, note: "efectivo", request_id: intento("pago") };
  ok("el gestor no se paga a sí mismo", (await P(V + "/commission-withdrawals", pago, gestor.h)).s === 403);
  const [p1, p2] = await Promise.all([P(V + "/commission-withdrawals", pago, moda.h), P(V + "/commission-withdrawals", pago, moda.h)]);
  const b1 = await saldo();
  ok("pagar dos veces a la vez paga una", p1.s === 201 && p2.s === 201 && p1.d.commission_withdrawal.id === p2.d.commission_withdrawal.id && Math.abs(b0.balance - b1.balance - 1) < 0.001 && Math.abs(b1.paid - b0.paid - 1) < 0.001, { p1, p2, b0, b1 });
  ok("no se paga más de lo debido", (await P(V + "/commission-withdrawals", { ...pago, amount: b1.available + 1, request_id: intento("mas") }, moda.h)).s === 400);
  ok("queda en el historial", (await pide(V + "/commission-withdrawals?status=paid", { h: moda.h })).d.commission_withdrawals?.some((w) => w.id === p1.d.commission_withdrawal.id && w.note === "efectivo"));
  if (sg.d.agent_sale) await P(`${manual}/${sg.d.agent_sale.id}/cancel`, {}, moda.h);

  // Análisis: mismos números que Pedidos y días de La Habana
  const a = await analisis(`from=${hoy}&to=${hoy}`), h = await resumen();
  ok("Análisis de hoy dice lo mismo que Resumen", Math.abs(a.sales.amount - h.today.amount) < 0.01 && Math.abs(a.sales.collected.amount - h.today.collected) < 0.01, { a: a.sales, h });
  ok("cobrado y por cobrar suman las ventas", Math.abs(a.sales.collected.amount + a.sales.due.amount - a.sales.amount) < 0.01, a.sales);
  ok("un día es una sola barra", a.sales.daily.length === 1 && a.sales.daily[0].date === hoy, a.sales.daily);
  const siete = await analisis(`from=${new Date(Date.parse(hoy) - 6 * 864e5).toISOString().slice(0, 10)}&to=${hoy}`);
  ok("7 días son 7 barras que suman el total", siete.sales.daily.length === 7 && Math.abs(siete.sales.daily.reduce((x, y) => x + y.amount, 0) - siete.sales.amount) < 0.01, siete.sales);
  const vieja = await analisis(`from=${encodeURIComponent(new Date(Date.now() - 6 * 864e5).toISOString())}&to=${encodeURIComponent(new Date().toISOString())}`);
  ok("la app instalada recibe los mismos días", vieja.from === siete.from && vieja.sales.amount === siete.sales.amount, { vieja: vieja.from, siete: siete.from });
  const pagados = Number((await pide(`${V}/orders?from=${hoy}&to=${hoy}&payment=paid`, { h: moda.h })).d.count);
  const manuales = Number(sql(`select count(*) from agestyles_agent_sale where seller_id='${moda.id}' and source='manual' and status='paid' and deleted_at is null and (created_at at time zone 'America/Havana')::date='${hoy}'`));
  ok("lo cobrado son los pedidos que Pedidos da por pagados", a.sales.collected.count === pagados + manuales, { cobrados: a.sales.collected, pagados, manuales });
  ok("lo acordado en CUP incluye lo cobrado", a.cup.agreed.count >= a.cup.paid.count, a.cup);
  ok("sin sesión, 401", (await pide(V + "/sales-summary")).s === 401 && (await pide(manual)).s === 401);

  // Sin gestores en el plan se siguen abriendo y anulando
  const plan = sql(`select coalesce(metadata->>'agestyles_plan','') from seller where id='${moda.id}'`);
  const s5 = (await P(ventas, venta(), moda.h)).d.agent_sale?.id;
  sql(`update store set metadata = jsonb_set(coalesce(metadata,'{}'), '{agestyles_plans}', coalesce(metadata->'agestyles_plans','[]') || '[{"id":"lab-sin-gestores","name":"Lab sin gestores","description":"","price_usd":0,"modules":[],"limits":{}}]')`);
  sql(`update seller set metadata = coalesce(metadata,'{}') || '{"agestyles_plan":{"plan_id":"lab-sin-gestores"}}' where id='${moda.id}'`);
  try {
    ok("el plan sin gestores cierra Comisiones", (await pide(V + "/sales-agents", { h: moda.h })).s === 403);
    ok("pero la venta se abre y se anula", (await pide(`${manual}/${s5}`, { h: moda.h })).s === 200 && (await P(`${manual}/${s5}/cancel`, {}, moda.h)).s === 200);
    ok("y Resumen enseña lo de hoy", (await pide(V + "/sales-summary", { h: moda.h })).s === 200);
  } finally {
    sql(plan ? `update seller set metadata = jsonb_set(metadata,'{agestyles_plan}','${plan}') where id='${moda.id}'` : `update seller set metadata = metadata - 'agestyles_plan' where id='${moda.id}'`);
  }
});

await bloque("46. Administración: tiendas, altas, personas y planes", async () => {
  const S = A + "/admin/agestyles", T = S + "/stores", G = (u, h = admin) => pide(u, { h });
  const D = (u, h = admin) => pide(u, { method: "DELETE", h });
  const est = (id) => sql(`select status from seller where id='${id}'`);
  const avisos = (codigo, id) => Number(sql(`select count(*) from agestyles_notification where event_code='${codigo}' and seller_id='${id}'`));
  const correos = (codigo, id) => Number(sql(`select count(*) from agestyles_notification_delivery d join agestyles_notification n on n.id=d.notification_id where n.event_code='${codigo}' and n.seller_id='${id}' and d.channel='email'`));
  const entra = async (email, actor = "member") => P(`${api}/auth/${actor}/emailpass`, { email, password: "Laboratorio-2026" });

  // 1. Permisos: ninguna de las rutas nuevas vale para una tienda, un comprador o sin sesión
  const rutas = [["GET", "/stores"], ["POST", "/stores"], ["GET", `/stores/${bodega.id}`], ["POST", `/stores/${bodega.id}/manage`], ["DELETE", `/stores/${bodega.id}/manage`], ["POST", `/stores/${bodega.id}/reject`], ["GET", `/stores/${bodega.id}/profile`], ["POST", `/stores/${bodega.id}/profile`], ["POST", `/stores/${bodega.id}/owner-invite`], ["POST", "/announcements"], ["POST", "/people"], ["POST", "/plans"]];
  for (const [method, r] of rutas) {
    const s = []; for (const h of [moda.h, lectura.h, ana.h, {}]) s.push((await pide(S + r, { method, h, ...(method === "POST" ? { body: { action: "grant_admin", email: "x@lab.example" } } : {}) })).s);
    ok(`${method} ${r.replace(bodega.id, ":id")}: solo administración`, s.every((x) => x === 401), s);
  }

  // 2. Alta con un solo envío, dirección limpia y WhatsApp
  const alta = async (quien, name, extra = {}) => P(`${L}/store/agestyles/store-application/submit`, { name, description: "Dulces y tartas por encargo", whatsapp: "52223344", ...extra }, quien.h);
  const yane = await comprador("yane"), rita = await comprador("rita"), nombre = `Dulces ${X}`, limpio = `dulces-${X.toLowerCase()}`;
  ok("sin WhatsApp no se envía", (await alta(yane, nombre, { whatsapp: "" })).s === 400);
  const envios = await Promise.all([1, 2].map(() => alta(yane, nombre)));
  ok("un doble toque crea una sola tienda", envios.every((x) => x.s === 200 && x.d.application.status === "pending_approval") && sql(`select count(*) from seller where name='${nombre}'`) === "1", envios.map((x) => x.d));
  const id = sql(`select id from seller where name='${nombre}'`);
  ok("dirección limpia", sql(`select handle from seller where id='${id}'`) === limpio);
  ok("la cuenta de la dueña no queda a la vista", /\.invalid$/.test(sql(`select email from seller where id='${id}'`)));
  ok("mismo nombre: se explica", /llama/.test((await alta(rita, nombre)).d.message ?? ""));
  ok("dirección ocupada: número corto", (await alta(rita, `${nombre} !`)).s === 200 && sql(`select handle from seller where name='${nombre} !'`) === `${limpio}-2`);
  const antigua = await comprador("antigua");
  await P(`${L}/store/agestyles/store-application`, { name: `Vieja ${X}`, description: "Ropa de segunda mano", public_email: `v${X}@lab.example`.toLowerCase() }, antigua.h);
  ok("la app anterior sigue pudiendo enviar", (await P(`${L}/store/agestyles/store-application/submit`, { name: `Vieja ${X}`, description: "Ropa de segunda mano", public_email: `v${X}@lab.example`.toLowerCase() }, antigua.h)).s === 200);

  // 3. Pedir cambios, corregir y reenviar
  const pend = async () => (await G(S + "/pending")).d.pending.stores, antes = await pend();
  ok("pedir cambios necesita motivo", (await P(`${T}/${id}/reject`, {}, admin)).s === 400);
  const re = await Promise.all([1, 2].map(() => P(`${T}/${id}/reject`, { reason: "Falta decir qué dulces vendes" }, admin)));
  ok("se devuelve una vez", re.every((x) => x.s === 200) && re.filter((x) => x.d.changed).length === 1, re);
  const sol = (await G(`${L}/store/agestyles/store-application`, yane.h)).d.application;
  ok("la persona lee el motivo", sol.status === "rejected" && /dulces vendes/.test(sol.reason), sol);
  ok("ya no espera a la administración", (await pend()) === antes - 1 && (await G(T)).d.rejected.includes(id));
  await espera(2);
  ok("aviso y correo del rechazo", avisos("seller_store_rejected", id) === 1 && correos("seller_store_rejected", id) === 1);
  const otra = await alta(yane, `${nombre} Vedado`);
  ok("reenvía la misma solicitud", otra.d.application?.status === "pending_approval" && sql(`select name||'|'||handle from seller where id='${id}'`) === `${nombre} Vedado|${limpio}-vedado`, otra);
  ok("vuelve a la cola", (await pend()) === antes);
  ok("una tienda abierta no se devuelve", [400, 403].includes((await P(`${T}/${moda.id}/reject`, { reason: "No corresponde" }, admin)).s));
  await P(`${A}/admin/sellers/${id}/approve`, {}, admin); await espera(3);
  ok("aprobación también por correo", correos("seller_store_approved", id) === 1);

  // 4. Gestionar una tienda sin ser miembro de ninguna, y escaladas
  const ge = await Promise.all([1, 2].map(() => P(`${T}/${bodega.id}/manage`, {}, admin)));
  const yo = { authorization: `Bearer ${ge[0].d.token}`, "x-seller-id": bodega.id };
  ok("entra como Administración, una sola vez", ge.every((x) => x.s === 200) && sql(`select count(*)||'|'||max(sm.role_id)||'|'||bool_or(sm.is_owner) from seller_member sm join member m on m.id=sm.member_id where sm.seller_id='${bodega.id}' and m.email='admin@lab.example' and sm.deleted_at is null`) === "1|role_seller_administration|false", ge);
  ok("abre Negocio en ella", (await G(`${N}/vendor/sellers/me?fields=id,name`, yo)).s === 200 && (await G(`${N}/vendor/agestyles/orders/summary`, yo)).s === 200);
  ok("solo en ella", (await G(`${N}/vendor/sellers/me`, { ...yo, "x-seller-id": moda.id })).s === 403);
  ok("un miembro no entra en otra tienda", (await G(`${N}/vendor/sellers/me`, { ...moda.h, "x-seller-id": bodega.id })).s === 403);
  const suya = sql(`select id from seller_member where seller_id='${lectura.id}' and role_id='role_seller_support' and deleted_at is null limit 1`);
  ok("quien solo lee no se sube el rol", (await P(`${N}/vendor/sellers/${lectura.id}/members/${suya}`, { role_id: "role_seller_administration" }, lectura.h)).s === 403);
  ok("la ficha lo dice", (await G(`${T}/${bodega.id}`)).d.store.mine?.managed === true);
  const f = (await G(`${T}/${moda.id}`)).d.store;
  ok("cifras de la ficha", f.products > 0 && f.orders.total >= f.orders.open && f.has_owner && f.mine === null, f);
  ok("dejar de gestionarla", (await D(`${T}/${bodega.id}/manage`)).s === 200 && (await G(`${N}/vendor/sellers/me`, yo)).s === 403 && (await D(`${T}/${bodega.id}/manage`)).s === 200);
  const pg = await P(`${T}/${sql(`select id from seller where name='${nombre} !'`)}/manage`, {}, admin);
  ok("también una pendiente", pg.s === 200 && pg.d.status === "pending_approval", pg);

  // 5. Suspender: termina lo suyo y no vende nada nuevo
  const g = await compra(ana, [[vm, 1]]), p = pedidoDe(g.grupo, moda), p2 = pedidoDe((await compra(ana, [[vm, 1]])).grupo, moda);
  const carro = (await P(L + "/store/carts", { region_id: region }, ana.h)).d.cart;
  await P(`${L}/store/carts/${carro.id}/line-items`, { offer_id: vm.id, quantity: 1 }, ana.h);
  const C = `${N}/vendor/agestyles/closing-orders`;
  ok("abierta, esa pantalla no responde", [400, 403].includes((await G(C, moda.h)).s));
  await P(`${A}/admin/sellers/${moda.id}/suspend`, { reason: "Revisión de prueba" }, admin);
  const cola = await G(C, moda.h);
  ok("ve sus pedidos abiertos", cola.s === 200 && cola.d.orders.some((o) => o.id === p.id) && cola.d.store.reason === "Revisión de prueba", cola);
  ok("lo demás sigue cerrado", (await G(`${N}/vendor/products?limit=1`, moda.h)).s === 403 && (await G(`${N}/vendor/agestyles/pos`, moda.h)).s === 403);
  ok("otra tienda, otro rol o sin sesión no", (await G(C, { ...bodega.h, "x-seller-id": moda.id })).s === 403 && (await G(C, {})).s === 401 && (await G(C, ana.h)).s === 401);
  const ajeno = sql(`select l.order_id from order_order_seller_seller l where l.seller_id<>'${moda.id}' and l.deleted_at is null limit 1`);
  if (ajeno) ok("ni un pedido ajeno", (await P(`${C}/${ajeno}/cancel`, { reason: "No es mío" }, moda.h)).s === 404);
  await Promise.all([1, 2].map(() => P(`${C}/${p.id}/advance`, { from: "pending" }, moda.h)));
  ok("dos toques, una preparación", sql(`select count(*) from order_fulfillment ofu join fulfillment fu on fu.id=ofu.fulfillment_id where ofu.order_id='${p.id}' and fu.canceled_at is null`) === "1");
  for (const from of ["preparing", "ready", "dispatched"]) await P(`${C}/${p.id}/advance`, { from }, moda.h);
  const co = await Promise.all([1, 2].map(() => P(`${C}/${p.id}/collect`, { method: "cash" }, moda.h)));
  ok("lo entrega y lo cobra una vez", !(await G(C, moda.h)).d.orders.some((o) => o.id === p.id) && co.every((x) => x.s === 200) && co.filter((x) => x.d.changed).length === 1, co);
  ok("cancela el otro", (await P(`${C}/${p2.id}/cancel`, { reason: "No me queda" }, moda.h)).d.changed === true);
  ok("nada nuevo: ni añadir ni pagar", [400, 403].includes((await P(`${L}/store/carts/${carro.id}/line-items`, { offer_id: vm.id, quantity: 1 }, ana.h)).s) && (await P(`${L}/store/carts/${carro.id}/complete`, {}, ana.h)).s >= 400);
  const gs = await P(`${T}/${moda.id}/manage`, {}, admin);
  ok("la administración también puede terminarlos", gs.d.status === "suspended" && (await G(C, { authorization: `Bearer ${gs.d.token}`, "x-seller-id": moda.id })).s === 200);
  await D(`${T}/${moda.id}/manage`);
  await P(`${A}/admin/sellers/${moda.id}/unsuspend`, {}, admin); await espera(3);
  ok("avisa al reactivar", est(moda.id) === "open" && avisos("seller_store_reactivated", moda.id) > 0);

  // 6. Nueva tienda para otra persona y propietarios
  const duena = `duena-${X}@lab.example`.toLowerCase(), empleada = `empleada-${X}@lab.example`.toLowerCase();
  const nv = await P(T, { name: `Encargo ${X}`, owner_email: duena, whatsapp: "53334455" }, admin), nid = nv.d.store?.id;
  ok("nace abierta y sin propietario", nv.s === 201 && est(nid) === "open" && (await G(`${T}/${nid}`)).d.store.owner_invite?.email === duena, nv);
  ok("sin aviso de «por aprobar»", Number(sql(`select count(*) from agestyles_notification where event_code='admin_store_registered' and body like '%Encargo ${X}%'`)) === 0);
  const acepta = async (email, enlace, nombreP) => {
    const { d } = await P(`${api}/auth/member/emailpass/register`, { email, password: "Laboratorio-2026" });
    return P(`${N}/vendor/members/invites/accept`, { invite_token: new URL(enlace).searchParams.get("token"), first_name: nombreP }, { authorization: `Bearer ${d.token}` });
  };
  const inv = await P(`${T}/${nid}/owner-invite`, { email: duena }, admin);
  if (ok("reenvía la invitación con enlace", inv.s === 200 && !!inv.d.link, inv)) {
    ok("otra persona no la puede usar", (await acepta(empleada, inv.d.link, "Eva")).s >= 400);
    ok("quien la acepta es propietaria", (await acepta(duena, inv.d.link, "Dora")).s === 200 && sql(`select m.email from seller_member sm join member m on m.id=sm.member_id where sm.seller_id='${nid}' and sm.is_owner and sm.deleted_at is null`) === duena);
  }
  await P(`${T}/${nid}/manage`, {}, admin);
  const socia = sql(`select sm.id from seller_member sm join member m on m.id=sm.member_id where sm.seller_id='${nid}' and m.email='admin@lab.example' and sm.deleted_at is null`);
  const hp = await Promise.all([1, 2].map(() => P(S + "/people", { action: "make_owner", email: "admin@lab.example", seller_member_id: socia }, admin)));
  ok("un solo propietario", hp.every((x) => x.s === 200) && sql(`select count(*) from seller_member where seller_id='${nid}' and is_owner and deleted_at is null`) === "1", hp);
  ok("un propietario no se quita", (await D(`${T}/${nid}/manage`)).s >= 400);
  const suyaDora = sql(`select sm.id from seller_member sm join member m on m.id=sm.member_id where sm.seller_id='${nid}' and m.email='${duena}' and sm.deleted_at is null`);
  await P(S + "/people", { action: "make_owner", email: duena, seller_member_id: suyaDora }, admin); await D(`${T}/${nid}/manage`);

  // 7. Nombre y dirección, con la antigua en pie
  const cambio = await P(`${T}/${nid}/profile`, { name: `Encargos ${X}`, handle: `@encargos-${X}`, description: "Por encargo" }, admin);
  ok("cambia nombre, @ y descripción", cambio.d.profile?.handle === `encargos-${X}`.toLowerCase() && cambio.d.profile.old_handles.length === 1, cambio);
  ok("la dirección antigua lleva a la nueva", (await G(`${L}/store/agestyles/store-address?antes=${cambio.d.profile.old_handles[0]}`, {})).d.handle === cambio.d.profile.handle);
  ok("nadie se queda la antigua ni la de otra", (await P(`${T}/${bodega.id}/profile`, { handle: cambio.d.profile.old_handles[0] }, admin)).s === 400 && (await P(`${T}/${bodega.id}/profile`, { handle: "a b" }, admin)).s === 400);

  // 8. Avisos
  const av = { title: `Aviso ${X}`, body: "Mañana hay mantenimiento.", audience: "open", request_id: `lab-${X}-0001` };
  const ea = await Promise.all([1, 2].map(() => P(S + "/announcements", av, admin)));
  ok("a las abiertas, una vez", ea.every((x) => x.s === 200) && Number(sql(`select count(*) from agestyles_notification where title='Aviso ${X}'`)) === ea[0].d.people, ea);
  ok("está en su bandeja", (await G(`${N}/vendor/agestyles/notifications?limit=5`, moda.h)).d.notifications.some((n) => n.title === `Aviso ${X}`));
  ok("sin texto o sin destino, 400", (await P(S + "/announcements", { ...av, body: "" }, admin)).s === 400 && (await P(S + "/announcements", { ...av, audience: "x" }, admin)).s === 400);

  // 9. Dirección web pedida
  await P(`${N}/vendor/agestyles/subdomain`, { name: `web${X}`.toLowerCase() }, belleza.h);
  ok("la petición avisa a la administración", Number(sql(`select count(*) from agestyles_notification where event_code='admin_subdomain_request' and body like '%web${X.toLowerCase()}%'`)) >= 1);

  // 10. Pago de plan en mano
  await P(S + "/plans", { action: "save_plan", plan: { id: `lab-${X}`.toLowerCase(), name: `Lab de pago ${X}`, description: "Lab", price_usd: 10, modules: [], limits: { products: 50, images_per_product: 8, members: 3 } } }, admin);
  const pl = (await G(S + "/plans")).d, plan = pl.plans.find((x) => !x.archived && x.price_usd > 0 && !["empresa", "gratis", "prueba"].includes(x.id));
  if (ok("hay un plan de pago", !!plan)) {
    const cobro = { action: "register_payment", seller_id: nid, plan_id: plan.id, period: "monthly", currency: "usd", method: "cash", request_id: `lab-${X}-pago` };
    const fin = () => sql(`select metadata->'agestyles_plan'->>'ends_at' from seller where id='${nid}'`);
    const rp = await Promise.all([1, 2].map(() => P(S + "/plans", cobro, admin))), una = fin();
    ok("dos toques, un cobro", rp.every((x) => x.s === 200) && rp[0].d.collected.filter((x) => x.seller_id === nid).length === 1 && new Date(una) - Date.now() < 32 * 864e5, { una });
    await P(S + "/plans", { ...cobro, request_id: `lab-${X}-pag2` }, admin);
    ok("otro cobro alarga desde el fin", new Date(fin()) - new Date(una) > 27 * 864e5);
    ok("una transferencia pide referencia", (await P(S + "/plans", { ...cobro, method: "transfer", request_id: `lab-${X}-pag3` }, admin)).s === 400);
    ok("la tienda lo ve en su historial", sql(`select jsonb_array_length(metadata->'agestyles_plan_payments') from seller where id='${nid}'`) === "2");
    ok("un plan con tiendas no se elimina", (await P(S + "/plans", { action: "delete_plan", plan_id: plan.id }, admin)).s === 400);
  }
  const np = await P(S + "/plans", { action: "save_plan", plan: { name: `Efimero ${X}`, price_usd: "9", modules: [], limits: {} } }, admin), nuevo = np.d.plans?.find((x) => x.name === `Efimero ${X}`);
  ok("uno sin tiendas, sí", (await P(S + "/plans", { action: "delete_plan", plan_id: nuevo?.id }, admin)).d.plans?.every((x) => x.id !== nuevo.id));

  // 11. Bloquear y desbloquear
  const Q = (b) => P(S + "/people", b, admin);
  ok("nunca a uno mismo", (await Q({ action: "block", email: "admin@lab.example", reason: "Prueba del laboratorio" })).s === 409);
  ok("con motivo", (await Q({ action: "block", email: luis.email })).s === 400);
  ok("bloquea", (await Q({ action: "block", email: luis.email, reason: "No recoge sus pedidos" })).d.person?.blocked === "No recoge sus pedidos");
  ok("su sesión deja de valer", (await G(`${L}/store/customers/me`, luis.h)).s === 401);
  const no = await entra(luis.email, "customer");
  ok("no vuelve a entrar y lee por qué", no.s === 403 && /No recoge/.test(no.d.message), no);
  ok("con otra contraseña no se delata el bloqueo", (await P(`${api}/auth/customer/emailpass`, { email: luis.email, password: "otra-cosa" })).s === 401);
  ok("ni compra como invitado con ese correo", (await compra({ email: luis.email, h: {} }, [[vb, 1]])).fin?.d.order_group === undefined);
  await Q({ action: "block", email: duena, reason: "Prueba del laboratorio" });
  ok("tampoco en Negocio", (await entra(duena)).s === 403);
  await Q({ action: "unblock", email: duena }); await Q({ action: "unblock", email: luis.email });
  ok("desbloquear devuelve la entrada", (await entra(luis.email, "customer")).s === 200 && (await entra(duena)).s === 200);
  ok("enlace de contraseña", (await Q({ action: "send_password_link", email: luis.email })).s === 200);

  // 12. El registro nombra lo nuevo
  await espera(1);
  const reg = (await G(S + "/activity?area=stores")).d.entries.map((x) => x.label);
  ok("el registro lo dice con palabras", reg.some((x) => /gestionar/.test(x)) && reg.some((x) => /Pidió cambios/.test(x)) && !reg.some((x) => /Otro cambio/.test(x)), reg.slice(0, 12));
});

await bloque("47. Administración: pedidos, productos, codificadores, pendientes y registro", async () => {
  const S = A + "/admin/agestyles", O = S + "/orders", R = S + "/products";
  const g = async (ruta, h = admin) => pide(S + ruta, { h });
  const nuevo = async (n = 1) => { const c = await compra(ana, [[vm, n]]); if (c.error) throw new Error(JSON.stringify(c.error.d)); return pedidoDe(c.grupo, moda); };
  const estado = async (id) => (await pide(`${A}/admin/orders/${id}?fields=id,status,metadata,fulfillments.id,fulfillments.canceled_at,fulfillments.packed_at,fulfillments.shipped_at,fulfillments.delivered_at`, { h: admin })).d.order;

  // Permisos: ni una tienda, ni un comprador, ni nadie sin sesión
  for (const ruta of ["/pending", "/activity", "/orders", "/orders/export", "/products", "/overview"])
    ok(`${ruta}: solo administración`, (await g(ruta)).s === 200 && (await g(ruta, moda.h)).s === 401 && (await g(ruta, ana.h)).s === 401 && (await g(ruta, {})).s === 401);

  // Pendientes y métricas
  const pend = (await g("/pending")).d.pending;
  ok("todas las colas se cuentan", Object.keys(pend).length === 9 && Object.values(pend).every((n) => typeof n === "number"), pend);
  ok("tiendas y pagos cuadran con la base", pend.stores === Number(sql("select count(*) from seller where status='pending_approval' and deleted_at is null")) && pend.payments === Number(sql("select count(*) from agestyles_manual_payment where status='pending' and deleted_at is null")), pend);
  const p = await nuevo(1), hoy = new Date().toLocaleDateString("sv-SE", { timeZone: "America/Havana" });
  const r = (await g(`/overview?from=${hoy}&to=${hoy}`)).d;
  ok("resumen de hoy: un día, con el pedido", r.days === 1 && r.series.length === 1 && r.orders.current >= 1 && r.revenue.current.USD > 0, r);
  ok("lo pedido no es lo cobrado", (r.collected.current.USD ?? 0) < r.revenue.current.USD, { p: r.revenue, c: r.collected });
  ok("abiertas sin pedidos cuadra", (await g("/overview?days=30")).d.stores_without_sales === Number(sql("select count(*) from seller s where s.status='open' and s.deleted_at is null and not exists (select 1 from order_order_seller_seller l join \"order\" o on o.id=l.order_id where l.seller_id=s.id and l.deleted_at is null and o.deleted_at is null and o.is_draft_order=false and o.status not in ('draft','canceled') and (o.created_at at time zone 'America/Havana')::date > (now() at time zone 'America/Havana')::date - 30)")));
  ok("fechas imposibles, 400", (await g("/overview?from=2026-02-30")).s === 400 && (await g("/overview?from=2020-01-01&to=2026-01-01")).s === 400);

  // Buscar pedidos
  const lista = async (q) => (await pide(`${O}?${q}`, { h: admin })).d;
  ok("el número exacto sale solo", (await lista(`q=${p.display_id}`)).orders?.[0]?.id === p.id, await lista(`q=${p.display_id}`));
  ok("filtra por tienda", (await lista(`tienda=${moda.id}`)).orders.every((o) => o.seller.id === moda.id) && !(await lista(`tienda=${bodega.id}&q=%23${p.display_id}`)).orders.some((o) => o.id === p.id));
  ok("busca por el nombre de la tienda", (await lista("q=malecon")).orders.some((o) => o.id === p.id));
  ok("tienda imposible, 400", (await pide(`${O}?tienda=x`, { h: admin })).s === 400);
  const total = (await lista(`q=${p.display_id}`)).orders[0].total, ref = `REF254${X}`;
  const pago = () => P(`${L}/store/orders/${p.id}/manual-payments`, { amount: total, currency_code: "usd", method: "transfer", reference: ref, seller_id: moda.id }, ana.h);
  const m = (await pago()).d.manual_payment;
  ok("busca por referencia de pago", (await lista(`q=${ref}`)).orders?.[0]?.id === p.id);
  const cola = (await pide(`${A}/admin/manual-payments?status=pending`, { h: admin })).d.manual_payments.find((x) => x.id === m.id);
  ok("el pago dice pedido, tienda y comprador", cola?.order_number === p.display_id && /Malec/.test(cola.store) && cola.buyer === "Ana Prueba", cola);
  const csv = await pide(`${O}/export?q=${p.display_id}`, { h: admin });
  ok("exporta con la tienda", csv.s === 200 && /;Tienda;/.test(csv.d) && /Malec/.test(csv.d), csv.d);

  // Cobro, etapas y cancelación con doble toque
  const u = `${O}/${p.id}`;
  ok("con comprobante sin revisar no se cancela", [400, 403].includes((await P(`${u}/cancel`, { reason: "La tienda no responde" }, admin)).s));
  await P(`${A}/admin/manual-payments/${m.id}/verify`, {}, admin);
  ok("anular pide motivo", (await P(`${u}/void-payment`, {}, admin)).s === 400);
  const an = await Promise.all([1, 2].map(() => P(`${u}/void-payment`, { reason: "Se verificó por error" }, admin)));
  ok("anula una vez aunque se pulse dos", an.every((x) => x.s === 200) && an.filter((x) => x.d.changed).length === 1, an);
  const co = await Promise.all([1, 2].map(() => P(`${u}/collect`, { method: "cash" }, admin)));
  ok("registra un solo cobro", co.every((x) => x.s === 200) && co.filter((x) => x.d.changed).length === 1, co);
  await P(`${u}/void-payment`, { reason: "Se verificó por error" }, admin);
  const f0 = stock(vm.sku);
  await Promise.all([1, 2].map(() => P(`${u}/advance`, { from: "pending" }, admin)));
  let e = await estado(p.id); const viva = e.fulfillments.filter((f) => !f.canceled_at);
  ok("dos toques en avanzar crean una sola preparación", viva.length === 1 && !viva[0].packed_at, e);
  await P(`${u}/advance`, { from: "preparing" }, admin); await P(`${u}/advance`, { from: "preparing" }, admin);
  ok("repetir la misma etapa no avanza dos", !(await estado(p.id)).fulfillments.find((f) => !f.canceled_at).shipped_at);
  await P(`${u}/advance`, { from: "ready" }, admin); await P(`${u}/advance`, { from: "dispatched" }, admin);
  const atras = (from) => P(`${u}/back`, { fulfillment_id: viva[0].id, from }, admin);
  ok("deshace hasta una entrega", (await atras("delivered")).d.stage === "dispatched" && (await atras("dispatched")).d.stage === "ready" && !(await estado(p.id)).fulfillments[0].shipped_at);
  ok("cancelar pide motivo; una tienda no puede por aquí", (await P(`${u}/cancel`, {}, admin)).s === 400 && (await P(`${u}/cancel`, { reason: "porque sí" }, moda.h)).s === 401);
  const ca = await Promise.all([1, 2].map(() => P(`${u}/cancel`, { reason: "La tienda no responde" }, admin)));
  ok("cancela una vez aunque se pulse dos", ca.every((x) => x.s === 200) && ca.filter((x) => x.d.changed).length === 1, ca);
  e = await estado(p.id);
  ok("queda quién y por qué", e.status === "canceled" && e.metadata.agestyles_cancellation?.by === "marketplace" && e.metadata.agestyles_cancellation.reason === "La tienda no responde", e.metadata);
  const f1 = stock(vm.sku); ok("las unidades vuelven", f1.fisico === f0.fisico && f1.reservado === f0.reservado - 1, { f0, f1 });
  ok("pedido que no existe, 404", (await P(`${O}/order_01NOEXISTE/cancel`, { reason: "La tienda no responde" }, admin)).s === 404);
  const nota = await P(`${u}/note`, { note: "Llamé el lunes" }, admin);
  ok("nota interna y contacto de la tienda", nota.d.note?.note === "Llamé el lunes" && /administración/.test(nota.d.note.by) && (await pide(`${u}/note`, { h: admin })).d.store.id === moda.id, nota);

  // Productos
  const id = sql(`select v.product_id from product_variant v join offer o on o.variant_id=v.id where o.id='${vm.id}'`);
  const lp = async (q) => (await pide(`${R}?${q}`, { h: admin })).d;
  const deModa = await lp(`tienda=${moda.id}&estado=published`);
  ok("lista por tienda y estado", deModa.count > 0 && deModa.products.every((x) => x.state === "published"), deModa);
  ok("filtra por categoría y sin categoría", (await lp("categoria=none")).count + 0 >= 0 && (await pide(`${R}?categoria=x`, { h: admin })).s === 400);
  const ficha = async () => (await pide(`${R}/${id}`, { h: admin })).d.product;
  const antes = await ficha();
  ok("ficha con tienda y precio", antes.stores.some((s) => s.id === moda.id && s.variants[0]?.price > 0), antes);
  ok("encuentra por SKU", (await lp(`q=${encodeURIComponent(vm.sku)}`)).products.some((x) => x.id === id));
  await P(`${R}/${id}`, { title: `${antes.title} 254` }, admin);
  ok("edita el nombre", (await ficha()).title === `${antes.title} 254`); await P(`${R}/${id}`, { title: antes.title }, admin);
  ok("retirar pide motivo; una tienda no puede", (await P(`${R}/${id}/withdraw`, {}, admin)).s === 400 && (await P(`${R}/${id}/withdraw`, { reason: "Copia" }, moda.h)).s === 401);
  const re = await Promise.all([1, 2].map(() => P(`${R}/${id}/withdraw`, { reason: "Es una copia" }, admin)));
  ok("retira una vez aunque se pulse dos", re.every((x) => x.s === 200) && re.filter((x) => x.d.changed).length === 1, re);
  ok("sale de la venta", !(await ofertas(moda.id)).some((o) => o.id === vm.id) || sql(`select status from product where id='${id}'`) === "draft");
  const V = `${N}/vendor/agestyles/products/${id}/changes`, pub = await P(V, { publish: true }, moda.h);
  ok("la tienda no puede volver a publicarlo y lee el motivo", [400, 403].includes(pub.s) && /copia/.test(pub.d.message), pub);
  ok("ni quitar la marca editándolo", [400, 403].includes((await P(`${N}/vendor/products/${id}`, { metadata: { agestyles_withdrawn: "" } }, moda.h)).s));
  ok("la tienda lo sigue viendo", (await pide(V, { h: moda.h })).s === 200);
  await espera(2);
  ok("avisa a la tienda con el motivo", Number(sql(`select count(*) from agestyles_notification where event_code='seller_product_withdrawn' and seller_id='${moda.id}' and body like '%copia%'`)) > 0);
  ok("vuelve a la venta", (await P(`${R}/${id}/publish`, {}, admin)).d.status === "published" && (await ficha()).withdrawn === null);

  // Codificadores
  const cat = async (name, parent) => (await P(`${A}/admin/product-categories`, { name, handle: `${name}-${X}`.toLowerCase(), is_active: true, is_internal: false, ...(parent ? { parent_category_id: parent } : {}) }, admin)).d.product_category.id;
  const c1 = await cat("Lab254a"), c2 = await cat("Lab254b"), original = antes.category?.id;
  await P(`${R}/${id}`, { category_id: c1 }, admin);
  const mv = await Promise.all([1, 2].map(() => P(`${S}/codifiers/categories/${c1}/move`, { to: c2 }, admin)));
  ok("mueve los productos una vez", mv.every((x) => x.s === 200) && mv.reduce((a, x) => a + x.d.moved, 0) === 1 && (await ficha()).category?.id === c2, mv);
  ok("a la misma o a ninguna, 400", (await P(`${S}/codifiers/categories/${c1}/move`, { to: c1 }, admin)).s === 400 && (await P(`${S}/codifiers/categories/${c1}/move`, {}, admin)).s === 400);
  ok("vacía ya se borra", (await pide(`${S}/codifiers/categories/${c1}`, { method: "DELETE", h: admin })).s === 200);
  if (original) await P(`${S}/codifiers/categories/${c2}/move`, { to: original }, admin);
  const attrs = async () => (await pide(`${A}/admin/product-attributes?limit=200&fields=id,name,rank,product_id,metadata,*values`, { h: admin })).d.product_attributes.filter((a) => !a.product_id);
  const orden = (v) => [...v].sort((a, b) => a.rank - b.rank || a.name.localeCompare(b.name, "es")).map((x) => x.id);
  await P(`${A}/admin/product-attributes`, { name: `Talla orden ${X}`, handle: `talla-orden-${X}`.toLowerCase(), type: "multi_select", is_variant_axis: true, is_filterable: true, metadata: { agestyles_codifier: "size", size_type: `orden-${X}` }, values: ["S", "M", "L"].map((name, rank) => ({ name, rank })) }, admin);
  const talla = (await attrs()).find((a) => a.metadata?.agestyles_codifier === "size" && a.values.length > 1);
  if (ok("hay una lista de tallas", !!talla)) {
    const ids = orden(talla.values), reves = [...ids].reverse();
    ok("ordena las tallas", (await P(`${S}/codifiers/order`, { list: talla.id, ids: reves }, admin)).s === 200 && orden((await attrs()).find((a) => a.id === talla.id).values).join() === reves.join());
    ok("una lista incompleta se rechaza", (await P(`${S}/codifiers/order`, { list: talla.id, ids: ids.slice(1) }, admin)).s === 400);
    await P(`${S}/codifiers/order`, { list: talla.id, ids }, admin);
  }
  await Promise.all([1, 2].map(() => P(`${S}/codifiers/colors`, {}, admin)));
  const colores = (await attrs()).filter((a) => a.metadata?.agestyles_codifier === "color");
  ok("prepara una sola lista de colores", colores.length === 1 && colores[0].metadata.agestyles_colors_ready === true && new Set(colores[0].values.map((v) => v.name.toLowerCase())).size === colores[0].values.length, colores);

  // La ruta original de aprobar cambios queda cerrada
  ok("decidir solo por nuestra ruta", (await P(`${A}/admin/product-changes/prodch_01A/confirm`, {}, admin)).s === 404);

  // Registro
  await espera(1);
  const reg = (await g("/activity?area=orders")).d;
  ok("anota quién canceló y qué pedido", reg.entries.some((x) => /Canceló/.test(x.label) && x.target === `Pedido #${p.display_id}` && x.by), reg.entries?.slice(0, 5));
  ok("anota los productos", (await g(`/activity?area=products&target=${id}`)).d.entries.some((x) => /Retiró/.test(x.label)));
  ok("sin motivos ni textos escritos", Number(sql("select count(*) from agestyles_admin_log where detail::text ~* 'copia|responde|lunes|error'")) === 0);
  ok("no anota lo rechazado", Number(sql("select count(*) from agestyles_admin_log where target_id='order_01NOEXISTE'")) === 0);
  ok("nadie más lo lee", (await g("/activity", lectura.h)).s === 401);
});

await bloque("48. Comprador: nota, cancelar, sustituir comprobante, compra sin cuenta", async () => {
  const PED = (id) => `${L}/store/agestyles/orders/${id}`;
  const o = (await ofertas(moda.id)).filter((x) => x.inventory_quantity >= 4)[0];
  if (!ok("hay una oferta para probar", !!o)) return;

  // C9 y C10: existencias y tienda de cada línea del carrito.
  const q = await pide(`${L}/store/offers?id[]=${o.id}&region_id=${region}&fields=%2Bin_stock,%2Binventory_quantity,*seller`);
  ok("el carrito puede preguntar por sus ofertas", q.d.offers?.length === 1 && q.d.offers[0].seller?.id === moda.id && q.d.offers[0].in_stock === true, q);

  // C18: la nota viaja del carrito al pedido, y no admite cualquier cosa.
  const c = (await P(L + "/store/carts", { region_id: region }, ana.h)).d.cart, uc = `${L}/store/carts/${c.id}`;
  ok("una nota de 301 letras se rechaza en español", await (async () => { const r = await P(uc, { metadata: { delivery_note: "a".repeat(301) } }, ana.h); return r.s === 400 && /300/.test(r.d.message ?? ""); })());
  ok("una nota que no es texto se rechaza", (await P(uc, { metadata: { delivery_note: { x: 1 } } }, ana.h)).s === 400);
  await P(uc + "/line-items", { offer_id: o.id, quantity: 1 }, ana.h); await P(uc + "/customer", {}, ana.h);
  const nota = "Tocar en el 2.º piso, después de las 5";
  ok("la nota se guarda", (await P(uc, { email: ana.email, shipping_address: dir, billing_address: dir, metadata: { delivery_note: nota } }, ana.h)).s === 200);
  const env = (await pide(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, { h: ana.h })).d.shipping_options[moda.id];
  await P(uc + "/shipping-methods", { option_id: (env.find((x) => /domicilio/i.test(x.name)) ?? env[0]).id }, ana.h);
  const pc = (await P(L + "/store/payment-collections", { cart_id: c.id }, ana.h)).d.payment_collection;
  await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, ana.h);
  const g = (await P(uc + "/complete?fields=id,orders.id,orders.display_id,orders.seller.id", {}, ana.h)).d.order_group;
  if (!ok("la compra con nota termina", !!g)) return;
  const id = g.orders[0].id;
  ok("la nota llega al pedido", sql(`select metadata->>'delivery_note' from "order" where id='${id}'`) === nota);

  // C8 y C15: qué puede hacer el comprador, y de quién es el pedido.
  const v = await pide(PED(id), { h: ana.h });
  ok("ve su nota, sus productos y que puede cancelar", v.s === 200 && v.d.order.can_cancel === true && v.d.order.delivery_note === nota && v.d.order.lines[0]?.offer_id === o.id && !!v.d.order.lines[0]?.product_id, v);
  ok("otro comprador no lo ve", (await pide(PED(id), { h: luis.h })).s === 404);
  ok("sin sesión tampoco", (await pide(PED(id))).s === 401);
  ok("otro comprador no lo cancela", (await P(PED(id) + "/cancel", {}, luis.h)).s === 404);
  ok("sin sesión no se cancela", (await P(PED(id) + "/cancel", {})).s === 401);
  ok("la sesión de una tienda no sirve", (await P(PED(id) + "/cancel", {}, moda.h)).s >= 401);

  // C16: sustituir el comprobante mientras está en revisión.
  const total = Number((await pide(`${N}/vendor/orders/${id}?fields=id,total`, { h: moda.h })).d.order.total);
  const u = `${L}/store/orders/${id}/manual-payments`, manda = (reference, mas = {}, h = ana.h) => P(u, { amount: total, currency_code: "usd", method: "cash", reference, ...mas }, h);
  const p1 = await manda("EQUIVOCADO"); if (!ok("se envía un comprobante", p1.s === 201, p1)) return;
  const viejo = p1.d.manual_payment.id;
  ok("con comprobante ya no puede cancelar", (await pide(PED(id), { h: ana.h })).d.order.can_cancel === false && (await P(PED(id) + "/cancel", {}, ana.h)).s >= 400);
  ok("otro comprador no lo sustituye", (await manda("INTRUSO", { replaces: viejo }, luis.h)).s === 404);
  const dos = await Promise.all([manda("BUENO", { replaces: viejo }), manda("BUENO", { replaces: viejo })]);
  ok("doble toque al sustituir: entra uno", dos.filter((r) => r.s === 201).length === 1, dos);
  const lista = (await pide(u, { h: ana.h })).d.manual_payments;
  ok("queda uno en revisión y el anterior en el historial", lista.filter((x) => x.status === "pending").length === 1 && lista.find((x) => x.id === viejo)?.status === "rejected" && lista.length === 2, lista);
  const nuevo = lista.find((x) => x.status === "pending");
  ok("administración lo verifica", (await P(`${A}/admin/manual-payments/${nuevo.id}/verify`, {}, admin)).s === 200);
  ok("uno verificado no se sustituye", (await manda("TARDE", { replaces: nuevo.id })).s >= 400);

  // C8: cancelar devuelve la unidad y no se repite.
  const antes = stock(o.sku), otro = await compra(ana, [[o, 1]]), oid = otro.grupo?.orders[0].id;
  if (!ok("otra compra para cancelar", !!oid, otro)) return;
  ok("reserva su unidad", stock(o.sku).reservado === antes.reservado + 1);
  ok("un motivo de dos letras no vale", (await P(PED(oid) + "/cancel", { reason: "no" }, ana.h)).s === 400);
  const x = await Promise.all([P(PED(oid) + "/cancel", { reason: "Me equivoqué de talla" }, ana.h), P(PED(oid) + "/cancel", { reason: "Me equivoqué de talla" }, ana.h)]);
  ok("doble toque al cancelar: una sola cancelación", x.every((r) => r.s === 200) && x.filter((r) => r.d.changed).length === 1, x);
  ok("la unidad vuelve a la venta", stock(o.sku).reservado === antes.reservado, { antes, ahora: stock(o.sku) });
  const fin = (await pide(PED(oid), { h: ana.h })).d.order;
  ok("el comprador ve quién lo canceló y por qué", fin.can_cancel === false && fin.cancellation?.by === "customer" && /talla/.test(fin.cancellation.reason), fin);
  await espera(5);
  ok("la tienda recibe el aviso", Number(sql(`select count(*) from agestyles_notification where event_code='seller_order_canceled' and dedupe_key like '%${oid}%'`)) >= 1);

  // C2: comprar sin cuenta no deja ver el pedido a quien solo sabe el correo.
  const inv = await compra(null, [[o, 1]]), gid = inv.grupo?.id;
  if (!ok("compra sin cuenta", !!gid, inv)) return;
  sql(`update customer set email='${luis.email}' where id=(select customer_id from order_group where id='${gid}')`);
  ok("una cuenta con ese correo no ve el pedido", !JSON.stringify((await pide(`${L}/store/order-groups?limit=50`, { h: luis.h })).d).includes(gid));
  ok("ni lo cancela", (await P(PED(inv.grupo.orders[0].id) + "/cancel", {}, luis.h)).s === 404);
  const claim = (token, h) => P(L + "/store/agestyles/guest-orders/claim", { token }, h);
  ok("un enlace inventado no vincula nada", (await claim("bm8.bm8", luis.h)).s === 400);
  ok("sin sesión no se vincula", (await claim("bm8.bm8")).s === 401);
  ok("sin sesión no se pide el enlace", (await P(L + "/store/agestyles/guest-orders/link", {})).s === 401);
  const e = await P(L + "/store/agestyles/guest-orders/link", {}, luis.h);
  ok("pedir el enlace no dice si hay pedidos", (e.s === 200 && Object.keys(e.d).join() === "sent") || (e.s >= 400 && /correos/.test(e.d.message ?? "")), e);
  ok("el pedido sigue siendo del invitado", sql(`select c.has_account from order_group g join customer c on c.id=g.customer_id where g.id='${gid}'`) === "f");
});

await bloque("49. Tienda: búsqueda, ficha, guía de tallas, avisos y enlaces", async () => {
  const V = N + "/vendor/agestyles", get = (u, h) => pide(u, { h });
  const busca = async (q, extra = "") => (await get(`${L}/store/agestyles/catalog?region_id=${region}&q=${encodeURIComponent(q)}&limit=48${extra}`)).d;
  const todos = (await get(`${L}/store/agestyles/catalog?region_id=${region}&limit=48`)).d.products;

  // C3 · Búsqueda
  const largas = (p) => p.title.trim().split(/\s+/).filter((w) => /^[\p{L}]{4,}$/u.test(w));
  const uno = todos.find((p) => largas(p).length >= 2 && p.categories.length);
  if (ok("hay un producto con dos palabras y categoría", !!uno, todos.map((p) => p.title))) {
    const palabras = largas(uno), dentro = (r) => r.products?.some((p) => p.id === uno.id);
    const alReves = await busca([...palabras].reverse().join(" ")); ok("las palabras en otro orden lo encuentran", dentro(alReves), [palabras, alReves.count]);
    const porCategoria = await busca(uno.categories[0].name); ok("su categoría encuentra productos", porCategoria.count > 0, [uno.categories[0].name, porCategoria.count]);
    const conTienda = await busca(`${palabras[0]} ${uno.sellers[0].name}`); ok("una palabra y su tienda lo encuentran", dentro(conTienda), [uno.sellers[0].name, conTienda.count]);
    const primero = (await busca(palabras[0])).products[0]; ok("lo que lleva la palabra en el título va antes", primero?.title.toLowerCase().includes(palabras[0].toLowerCase()), primero);
    ok("una palabra que no está en ningún sitio da cero", (await busca(`${palabras[0]} xyzzyq`)).count === 0);
    const antes = sql(`select title from product where id='${uno.id}'`);
    await P(`${A}/admin/agestyles/products/${uno.id}`, { title: `Zapatillas ${X}` }, admin); await espera(65);
    const tenis = await busca(`tenis ${X}`); ok("«tenis» encuentra zapatillas", dentro(tenis), tenis.count);
    ok("la errata se sigue corrigiendo", !!(await busca(`sapatillas ${X}`)).search?.corrected);
    await P(`${A}/admin/agestyles/products/${uno.id}`, { title: antes }, admin);
  }

  // C13 · Guía de tallas
  const G = V + "/size-guides", foto = "https://ejemplo.test/tallas.jpg";
  const guias = { guides: [{ size_type: null, text: "S: 88 cm\nM: 93 cm", photo: null }, { size_type: "Talla de calzado", text: null, photo: foto }] };
  for (const [quien, h] of [["sin sesión", {}], ["otra tienda", { ...bodega.h, "x-seller-id": moda.id }], ["un comprador", { ...luis.h, "x-seller-id": moda.id }], ["el gestor", gestor.h], ["solo lectura", lectura.h]]) {
    const r = await P(G, guias, h); ok(`guía: ${quien} no la cambia`, [401, 403, 404].includes(r.s), r);
  }
  ok("una guía vacía se rechaza en español", /Escribe la guía/.test((await P(G, { guides: [{ size_type: "Talla" }] }, moda.h)).d.message));
  ok("una foto que no es https se rechaza", (await P(G, { guides: [{ photo: "javascript:alert(1)" }] }, moda.h)).s === 400);
  const dos = await Promise.all([P(G, guias, moda.h), P(G, guias, moda.h)]); ok("se guarda, también con doble toque", dos.every((r) => r.s === 200 && r.d.guides.length === 2), dos);
  const leida = await get(G, moda.h); ok("la tienda la lee con sus tipos de talla", leida.d.guides?.length === 2 && Array.isArray(leida.d.size_types) && leida.d.can_edit === true, leida);
  const info = (await get(V + "/store-info", moda.h)).d.info; ok("no pisa la información de la tienda", !!info.whatsapp || info.phones.length > 0, info);

  // C12 · Ficha
  const F = (id) => get(`${L}/store/agestyles/product-page/${id}`), prod = vm.product_id;
  const meta = sql(`select coalesce(metadata,'{}'::jsonb)::text from product where id='${prod}'`);
  sql(`update product set metadata = coalesce(metadata,'{}'::jsonb) || '{"agestyles_color_photos":{"https://ejemplo.test/a.jpg":"Azul"},"secreto_lab":"no","catalog_specifications":{"Medidas":"Pecho 92 cm"}}'::jsonb where id='${prod}'`);
  const ficha = await F(prod), t = ficha.d.stores?.find((s) => s.seller_id === moda.id);
  ok("la ficha dice cómo se recibe y se paga", ficha.s === 200 && t && typeof t.delivery === "boolean" && typeof t.pickup === "boolean" && "cash" in t.pays, ficha);
  ok("lleva la guía, las medidas y la foto del color", t?.size_guides.length === 2 && ficha.d.measures === "Pecho 92 cm" && ficha.d.color_photos["https://ejemplo.test/a.jpg"] === "Azul", ficha);
  ok("y nada más del producto, la tienda ni sus cuentas", !/secreto_lab|metadata|accounts|holder|private_place|whatsapp/.test(JSON.stringify(ficha.d)), ficha);
  const casa = (await get(V + "/home-delivery", moda.h)).d; ok("el coste es el de la compra", t?.delivery_price === (casa.offered ? casa.price : null), [t, casa]);
  sql(`update product set metadata=$x$${meta}$x$::jsonb where id='${prod}'`);
  ok("un producto que no existe da 404", (await F("prod_01NOEXISTE0")).s === 404);
  const borrador = sql(`select id from product where status<>'published' and deleted_at is null limit 1`); if (borrador) ok("un borrador también", (await F(borrador)).s === 404);

  // C17 · «Avísame» de serie, en productos de los que nadie ha elegido nada todavía
  const R = V + "/restock-alerts", estado = async (id) => (await get(`${L}/store/agestyles/restock-status/${id}`)).d;
  const sinElegir = sql(`select o.product_id, count(distinct o.variant_id) from offer o join product p on p.id=o.product_id and p.status='published' and p.deleted_at is null where o.seller_id='${moda.id}' and o.deleted_at is null and o.product_id not in (select product_id from agestyles_restock_watch where deleted_at is null) group by 1`).split("\n").filter(Boolean).map((l) => l.split("|"));
  const varias = sinElegir.find(([, n]) => Number(n) > 1)?.[0];
  if (ok("hay un producto con varias tallas", !!varias, sinElegir)) {
    ok("ofrece «Avísame» sin tocar nada", (await estado(varias)).enabled === true);
    ok("otra tienda no lo apaga", (await P(R, { product_id: varias, enabled: false }, bodega.h)).s === 404);
    ok("ni sin sesión", (await P(R, { product_id: varias, enabled: false }, {})).s === 401);
    const off = await Promise.all([P(R, { product_id: varias, enabled: false }, moda.h), P(R, { product_id: varias, enabled: false }, moda.h)]);
    ok("su tienda lo apaga, también con doble toque", off.every((r) => r.s === 200) && (await estado(varias)).enabled === false && sql(`select count(*) from agestyles_restock_watch where product_id='${varias}' and deleted_at is null`) === "1", off);
    const variante = sql(`select variant_id from offer where product_id='${varias}' and seller_id='${moda.id}' and deleted_at is null limit 1`);
    ok("apagado, no admite peticiones", (await P(L + "/store/agestyles/restock-alerts", { product_id: varias, variant_id: variante }, ana.h)).s === 404);
    const solo = await P(R, { product_id: varias, enabled: true, shown: false }, moda.h); ok("se ofrece sin dejarlo en las listas", solo.d.enabled === true && solo.d.shown === false && (await estado(varias)).enabled, solo);
    ok("la app de antes lo deja también en las listas", (await P(R, { product_id: varias, enabled: true }, moda.h)).d.shown === true);
    await P(R, { product_id: varias, enabled: true, shown: false }, moda.h);
  }
  // Por SKU: nunca tuvo más de una unidad según sus movimientos.
  const unica = sinElegir.find(([id, n]) => Number(n) === 1 && sql(`select count(*) from agestyles_inventory_movement where sku in (select sku from offer where product_id='${id}') and (quantity_after>1 or quantity_before>1)`) === "0")?.[0];
  if (unica) ok("una pieza única no lo ofrece", (await estado(unica)).enabled === false, unica);
  await P(G, { guides: [] }, moda.h); ok("la guía se puede vaciar", (await get(G, moda.h)).d.guides?.length === 0);
});

await bloque("50. Ajustes de la tienda, cuenta, cobro y cierre", async () => {
  const V = N + "/vendor/agestyles", get = (u, h) => pide(u, { h }), info = async (t) => (await get(V + "/store-info", t.h)).d.info;
  const publica = async (t) => (await get(`${L}/store/agestyles/store-info?seller_id=${t.id}`, {})).d.info;
  // «Solo lectura» y «gestor» entrando en la tienda de otro, y sin sesión.
  const ajenos = [["sin sesión", {}], ["otra tienda", { ...moda.h, "x-seller-id": bodega.id }], ["un comprador", { ...luis.h, "x-seller-id": bodega.id }]];
  const cierra = async (nombre, ruta, cuerpo) => { for (const [quien, h] of ajenos) { const r = await P(V + ruta, cuerpo, h); ok(`${nombre}: ${quien} no puede`, [401, 403, 404].includes(r.s), r); } };

  // G-01 y G-03 · Entrega y recogida
  const antes = (await get(V + "/home-delivery", bodega.h)).d; const base = await info(bodega);
  await cierra("entrega", "/home-delivery", { offered: false, pickup: true, location_public: false });
  ok("entrega: solo lectura no puede", (await P(V + "/home-delivery", { offered: false }, lectura.h)).s === 403);
  const sinSitio = await P(V + "/home-delivery", { offered: false, pickup: true, location_public: true, area: "", reference: "" }, bodega.h);
  ok("recogida sin municipio ni referencia se rechaza", sinSitio.s === 400 && /municipio/.test(sinSitio.d.message), sinSitio);
  ok("ni recogida ni domicilio se rechaza", (await P(V + "/home-delivery", { offered: false, pickup: false }, bodega.h)).s === 400);
  const soloRecogida = { offered: false, pickup: true, location_public: true, area: "Playa", reference: "Al lado del DHL" };
  const dos = await Promise.all([P(V + "/home-delivery", soloRecogida, bodega.h), P(V + "/home-delivery", soloRecogida, bodega.h)]);
  ok("solo recogida se guarda, también con doble toque", dos.every((r) => r.s === 200 && r.d.pickup && !r.d.offered && r.d.decided), dos);
  let pub = await publica(bodega); ok("la página dice solo recogida", pub.fulfillment.pickup && !pub.fulfillment.delivery && pub.address.reference === "Al lado del DHL", pub);
  const c1 = await compra(ana, [[vb, 1]], { envio: "pickup" }); const n1 = Object.values(c1.opciones ?? {}).flat().map((o) => o.name);
  ok("y la compra ofrece lo mismo", n1.length === 1 && /recogida/i.test(n1[0]), n1);
  const viejo = await P(V + "/store-info", { ...(await info(bodega)), fulfillment: { pickup: false, delivery: true, delivery_note: null } }, bodega.h);
  ok("una app antigua ya no puede contradecirlo", viejo.s === 200 && (await publica(bodega)).fulfillment.delivery === false, viejo);
  sql(`update seller set metadata = jsonb_set(metadata, '{agestyles_info,fulfillment}', '{"pickup":false,"delivery":true,"delivery_note":null}') where id='${bodega.id}'`);
  pub = await publica(bodega); ok("datos ya contradictorios se leen como la compra", pub.fulfillment.pickup && !pub.fulfillment.delivery, pub);
  const dir1 = (await get(L + "/store/agestyles/store-directory", {})).d.stores.find((s) => s.id === bodega.id); ok("el directorio también", dir1.pickup && !dir1.delivery, dir1);
  ok("sin publicar la ubicación no se pide", (await P(V + "/home-delivery", { offered: false, pickup: true, location_public: false }, bodega.h)).s === 200);
  const precio = { offered: true, price: 3, pickup: false };
  ok("solo domicilio se guarda", (await P(V + "/home-delivery", precio, bodega.h)).s === 200);
  pub = await publica(bodega); ok("y la página lo dice", !pub.fulfillment.pickup && pub.fulfillment.delivery, pub);
  await P(V + "/home-delivery", { offered: true, price: antes.price ?? 3, pickup: true, location_public: true, area: base.address.area || "Playa", reference: base.address.reference || "Lab" }, bodega.h);

  // G-02 · Avisos por tienda
  const leer = await get(V + "/notifications/unread", moda.h);
  ok("cada persona ve los avisos sin leer de sus tiendas y de ninguna más", leer.s === 200 && Object.keys(leer.d.unread).includes(moda.id) && !Object.keys(leer.d.unread).includes(bodega.id), leer);
  ok("sin sesión no", (await get(V + "/notifications/unread", {})).s === 401);

  // G-04 · Cómo te pagan
  const cuenta = { holder: "Ana Pérez Gómez", number: "9205 1299 7000 1234", currency: "CUP", phone: "+53 5249 7039" }, pago = { accepts_cash: true, accounts: [cuenta] };
  await cierra("cobro", "/payment-details", pago);
  ok("solo lectura no lo cambia ni lo ve", (await P(V + "/payment-details", pago, lectura.h)).s === 403 && (await get(V + "/payment-details", lectura.h)).s === 403);
  ok("el gestor de pedidos o de comisiones tampoco", (await P(V + "/payment-details", pago, gestor.h)).s === 403);
  const mala = await P(V + "/payment-details", { ...pago, accounts: [{ ...cuenta, number: "12" }] }, bodega.h); ok("un número mal escrito se rechaza sin repetirlo", mala.s === 400 && !/"12"/.test(mala.d.message), mala);
  ok("cuatro cuentas no caben", (await P(V + "/payment-details", { ...pago, accounts: [1, 2, 3, 4].map((i) => ({ ...cuenta, number: `920512997000123${i}` })) }, bodega.h)).s === 400);
  const filas = () => Number(sql(`select count(*) from agestyles_store_payment where seller_id='${bodega.id}'`)); const f0 = filas();
  const p2 = await Promise.all([P(V + "/payment-details", pago, bodega.h), P(V + "/payment-details", pago, bodega.h)]);
  ok("se guarda y el doble toque deja un solo cambio", p2.every((r) => r.s === 200) && filas() === f0 + 1, [p2, filas()]);
  ok("queda quién y cuándo", p2[0].d.changes?.[0]?.by && p2[0].d.changes[0].at, p2[0]);
  const avisos = () => Number(sql(`select count(*) from agestyles_notification where event_code='seller_payment_details_changed' and seller_id='${bodega.id}'`)); ok("el propietario recibe el aviso", avisos() >= 1);
  ok("el aviso no lleva el número", !/9205/.test(sql(`select string_agg(title||body||coalesce(target::text,''),' ') from agestyles_notification where event_code='seller_payment_details_changed'`)));
  const compraAna = await compra(ana, [[vb, 1]]), pedido = compraAna.grupo?.orders?.[0];
  if (ok("Ana compra", !!pedido, compraAna.error ?? compraAna.fin)) {
    const u = `${L}/store/orders/${pedido.id}/payment-details`, r = await get(u, ana.h);
    ok("Ana ve cómo pagar su pedido", r.d.payment?.accounts?.[0]?.number === "9205129970001234", r);
    ok("otro comprador no", (await get(u, luis.h)).s === 404); ok("ni sin sesión", [401, 404].includes((await get(u, {})).s));
    const porCarro = (h) => P(L + "/store/agestyles/payment-details", { cart_id: compraAna.cart.id }, h);
    ok("con el carrito de Ana, solo con su sesión", (await porCarro(ana.h)).d.payments?.length === 1 && (await porCarro({})).s === 404 && (await porCarro(luis.h)).s === 404);
  }
  const inv = await compra(null, [[vb, 1]]);
  if (ok("un invitado compra", !!inv.grupo, inv.error ?? inv.fin)) {
    const porCarro = () => P(L + "/store/agestyles/payment-details", { cart_id: inv.cart.id }, {});
    ok("y ve las cuentas en su confirmación", (await porCarro()).d.payments?.[0]?.accounts?.length === 1);
    sql(`update order_group set created_at = now() - interval '25 hours' where id='${inv.grupo.id}'`); ok("al día siguiente ya no", (await porCarro()).s === 404);
  }
  const abierto = await P(L + "/store/carts", { region_id: region }, {}); ok("un carrito sin comprar no enseña nada", (await P(L + "/store/agestyles/payment-details", { cart_id: abierto.d.cart.id }, {})).s === 404);
  const publico = JSON.stringify([await get(`${L}/store/agestyles/store-info?seller_id=${bodega.id}`, {}), await get(L + "/store/agestyles/store-directory", {}), await get(`${L}/store/sellers?limit=50&fields=%2Bmetadata`, {}), await get(`${api}/store/sellers?limit=50&fields=%2Bmetadata`, {})]);
  ok("ninguna ruta pública lo enseña", !/9205129970001234|Ana Pérez Gómez/.test(publico));
  const AU = `${A}/admin/agestyles/stores/${bodega.id}/payment-details`; ok("la administración lo cambia", (await P(AU, { accepts_cash: true, accounts: [] }, admin)).d.changes?.[0]?.by === "Administración de AgeStyles");
  ok("una tienda no entra por ahí", (await P(AU, pago, bodega.h)).s >= 401);

  // G-05 · Vacaciones y cierre
  const manana = new Date(Date.now() + 3 * 864e5).toISOString().slice(0, 10);
  await cierra("cierre", "/store-closure", { closed: true });
  ok("solo lectura no puede cerrar", (await P(V + "/store-closure", { closed: true }, lectura.h)).s === 403);
  ok("una fecha pasada se rechaza", (await P(V + "/store-closure", { closed: true, back_on: "2020-01-01" }, bodega.h)).s === 400);
  let carro = (await P(L + "/store/carts", { region_id: region }, {})).d.cart; const linea = (await P(`${L}/store/carts/${carro.id}/line-items?fields=%2Bitems.*`, { offer_id: vb.id, quantity: 1 }, {})).d.cart.items[0].id;
  const cerrada = await Promise.all([1, 2].map(() => P(V + "/store-closure", { closed: true, back_on: manana, note: "Vacaciones" }, bodega.h))); ok("se cierra, también con doble toque", cerrada.every((r) => r.s === 200 && r.d.closure?.back_on === manana), cerrada);
  ok("sus productos se siguen viendo", (await ofertas(bodega.id)).length > 0);
  ok("el directorio lo dice", (await get(L + "/store/agestyles/store-directory", {})).d.stores.find((s) => s.id === bodega.id)?.closure?.note === "Vacaciones");
  const anade = await compra(luis, [[vb, 1]]); ok("no se puede añadir", anade.error?.s >= 400 && /cerrada por ahora/.test(anade.error.d.message), anade.error);
  ok("ni subir la cantidad", (await P(`${L}/store/carts/${carro.id}/line-items/${linea}`, { quantity: 2 }, {})).s >= 400);
  await P(V + "/store-closure", { closed: false }, bodega.h); const lista = await compra(luis, [[vb, 1]]); ok("al abrir se vuelve a comprar", !!lista.grupo, lista.error ?? lista.fin);
  // Comprar lo que ya estaba en el carrito: se prepara abierta y se cierra justo antes de confirmar.
  { const h = luis.h; let c = (await P(L + "/store/carts", { region_id: region }, h)).d.cart; await P(`${L}/store/carts/${c.id}/line-items`, { offer_id: vb.id, quantity: 1 }, h); await P(`${L}/store/carts/${c.id}`, { email: luis.email, shipping_address: dir, billing_address: dir }, h);
    const { d } = await get(`${L}/store/agestyles/shipping-options?cart_id=${c.id}`, h); for (const l of Object.values(d.shipping_options)) await P(`${L}/store/carts/${c.id}/shipping-methods`, { option_id: l[0].id }, h);
    const pc = (await P(L + "/store/payment-collections", { cart_id: c.id }, h)).d.payment_collection; await P(`${L}/store/payment-collections/${pc.id}/payment-sessions`, { provider_id: "pp_system_default" }, h);
    await P(V + "/store-closure", { closed: true }, bodega.h); const s0 = stock(vb.sku); const fin = await P(`${L}/store/carts/${c.id}/complete`, {}, h);
    ok("comprar lo que ya estaba en el carrito se rechaza", !fin.d.order_group && /cerrada por ahora/.test(JSON.stringify(fin.d)), fin); ok("y no reserva nada", stock(vb.sku).reservado === s0.reservado);
    await P(V + "/store-closure", { closed: false }, bodega.h); ok("abierta, el mismo carrito se compra", !!(await P(`${L}/store/carts/${c.id}/complete`, {}, h)).d.order_group); }

  // G-08 · Nombre de la tienda
  const nombre = (await get(N + "/vendor/sellers/me?fields=id,name", bodega.h)).d.seller.name;
  await cierra("nombre", "/store-name", { name: "Robada" });
  ok("solo lectura no puede cambiarlo", (await P(V + "/store-name", { name: "Robada" }, lectura.h)).s === 403);
  const otro = (await get(N + "/vendor/sellers/me?fields=id,name", moda.h)).d.seller.name, repetido = await P(V + "/store-name", { name: otro.toUpperCase() }, bodega.h);
  ok("un nombre ya usado se rechaza con un mensaje claro", repetido.s === 400 && /Ya hay una tienda/.test(repetido.d.message), repetido);
  ok("cambia de nombre", (await P(V + "/store-name", { name: `Bodega ${X}` }, bodega.h)).d.name === `Bodega ${X}`);
  ok("y la administración recibe el aviso", Number(sql(`select count(*) from agestyles_notification where event_code='admin_store_renamed' and body like '%Bodega ${X}%'`)) >= 1);
  await P(V + "/store-name", { name: nombre }, bodega.h);
  const colada = await P(N + "/vendor/sellers/me", { metadata: { agestyles_plan: { plan_id: "x" } } }, bodega.h); ok("el perfil ya no acepta datos internos, como el plan", colada.s === 400, colada);
  ok("ni el nombre", (await P(N + "/vendor/sellers/me", { name: "Otra" }, bodega.h)).s === 400); ok("el logo y la descripción sí", (await P(N + "/vendor/sellers/me", { description: "Lab" }, bodega.h)).s === 200);

  // G-10 · Administración desde la tienda
  const equipo = `${N}/vendor/sellers/${bodega.id}/members`, correo = `socio-${X}@lab.example`.toLowerCase();
  ok("el propietario invita a una administración", (await P(equipo, { email: correo, role_id: "role_seller_administration" }, bodega.h)).s === 201);
  for (const [q, t] of [["solo lectura", lectura], ["almacén", almacen], ["gestor", gestor]]) ok(`${q} no puede darla`, (await P(`${N}/vendor/sellers/${t.id}/members`, { email: correo, role_id: "role_seller_administration" }, t.h)).s >= 400);
  sql(`delete from member_invite where email='${correo}'`);

  // G-06 · Mi cuenta. Va la última: cierra las sesiones de Belleza y deja su contraseña como estaba.
  const yo = cuentas.find((c) => c.email.includes("demo-belleza@")), entra = async (password) => P(api + "/auth/member/emailpass", { email: yo.email, password });
  ok("sin sesión no se cambia el nombre", (await P(V + "/my-account", { first_name: "X" }, {})).s === 401);
  ok("cambia su nombre", (await P(V + "/my-account", { first_name: "Belkis", last_name: "Lab" }, belleza.h)).d.member?.first_name === "Belkis"); ok("vacío no", (await P(V + "/my-account", { first_name: " " }, belleza.h)).s === 400);
  const nueva = "Laboratorio-Nueva-1", clave = (cur, nue, h = belleza.h) => P(V + "/my-account/password", { current_password: cur, new_password: nue }, h);
  ok("sin sesión no se cambia la contraseña", (await clave(yo.password, nueva, {})).s === 401);
  const malaClave = await clave("no-es-esta", nueva); ok("con la actual equivocada no, y no cierra la sesión", malaClave.s === 400 && (await get(N + "/vendor/sellers?limit=1", belleza.h)).s === 200, malaClave); ok("una corta no", (await clave(yo.password, "corta")).s === 400);
  const otroTelefono = { ...belleza.h, authorization: `Bearer ${(await entra(yo.password)).d.token}` }; const recordado = await P(N + "/business-session/member/start", {}, otroTelefono);
  ok("hay un segundo teléfono dentro y recordado", (await get(N + "/vendor/sellers?limit=1", otroTelefono)).s === 200 && recordado.s === 200, recordado); await espera(1.2);
  const cambio = await clave(yo.password, nueva);
  if (ok("cambia la contraseña", cambio.s === 200 && !!cambio.d.tokens?.member, cambio)) {
    ok("el otro teléfono queda fuera al momento", (await get(N + "/vendor/sellers?limit=1", otroTelefono)).s === 401); ok("y no se puede recuperar solo", (await P(N + "/business-session/member/renew", recordado.d, {})).s === 401);
    ok("la sesión de antes también", (await get(N + "/vendor/sellers?limit=1", belleza.h)).s === 401);
    belleza.h.authorization = `Bearer ${cambio.d.tokens.member}`; ok("este teléfono sigue dentro", (await get(N + "/vendor/sellers?limit=1", belleza.h)).s === 200); ok("y se puede recordar otra vez", (await P(N + "/business-session/member/start", {}, belleza.h)).s === 200);
    ok("la contraseña antigua ya no entra y la nueva sí", (await entra(yo.password)).s === 401 && (await entra(nueva)).s === 200);
    await espera(1.2); const segundo = `Bearer ${(await entra(nueva)).d.token}`; await espera(1.2);
    ok("cerrar en otros dispositivos pide la contraseña", (await P(V + "/my-account/sessions", {}, belleza.h)).s === 400);
    const solo = await P(V + "/my-account/sessions", { current_password: nueva }, belleza.h); ok("y los cierra", solo.s === 200 && (await get(N + "/vendor/sellers?limit=1", { ...belleza.h, authorization: segundo })).s === 401, solo);
    belleza.h.authorization = `Bearer ${solo.d.tokens?.member}`; ok("las demás personas siguen dentro", (await get(N + "/vendor/sellers?limit=1", moda.h)).s === 200);
    const vuelta = await clave(nueva, yo.password); ok("se deja como estaba", vuelta.s === 200, vuelta); belleza.h.authorization = `Bearer ${vuelta.d.tokens?.member}`;
    for (let i = 0; i < 5; i += 1) await clave("mala", nueva); const tope = await clave(yo.password, nueva); ok("tras cinco fallos hay que esperar", tope.s === 400 && /Demasiados intentos/.test(tope.d.message), tope);
  }
});

console.log(`\n${bien} bien, ${malos.length} mal`); for (const m of malos) console.log(" ✖", m);
