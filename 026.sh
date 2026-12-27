cat > $T/z.mjs <<'Z'
import * as l from "./lib.mjs"; const { A, N, L, P, belleza, admin, sql, corto, ofertas, pide } = l; const id = sql(`select p.id from product p join offer o on o.product_id=p.id where o.seller_id='${belleza.id}' and p.metadata ? 'agestyles_hidden_by_plan' limit 1`);
console.log("marca aún puesta en publicados:", sql(`select title,status,metadata from product where metadata ? 'agestyles_hidden_by_plan'`));
const asigna = (p, f) => P(A + "/admin/agestyles/plans", { action: "assign", seller_id: belleza.id, plan_id: p, ends_at: f }, admin);
console.log("la tienda lo pasa a borrador:", corto(await P(`${N}/vendor/products/${id}`, { status: "draft" }, belleza.h)), sql(`select status from product where id='${id}'`));
if (sql(`select status from product where id='${id}'`) !== "draft") sql(`update product set status='draft' where id='${id}'`); await asigna("pro", "2027-06-01"); console.log("tras el repaso del plan (plan al día):", sql(`select title,status from product where id='${id}'`));
await P(A + "/admin/agestyles/plans", { action: "assign", seller_id: belleza.id, plan_id: null }, admin);
Z
cd $T; node z.mjs; cd - >/dev/null
tel tap Tallas; sleep 3; tel foto c1; $T/u.sh 40
