. $T/f.sh
cat $T/base.mjs - > $T/env.mjs <<'E'
const c = await compra(luis, [[vb, 1]]); console.log("envio:", JSON.stringify(Object.values(c.opciones).flat().map((o) => [o.name, o.amount ?? o.calculated_price?.calculated_amount, o.price_type, o.insufficient_inventory])), "total envío", c.cart?.shipping_total, c.error?.d?.message ?? c.error?.s ?? "");
E
node $T/env.mjs
tel tap "Por municipio"; sleep 1; tel tap Guardar || true; tel baja 3; tel foto e1; tel ui | tail -24
