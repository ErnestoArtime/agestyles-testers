. $T/ir.sh
tel tap Cerrar; sleep 1; tel tap "Rol R8ITU"; sleep 3
cat > $T/r1.mjs <<'Z'
import * as l from "./lib.mjs"; const { A, N, P, admin, sql, corto, moda, comprador, L } = l; const id = sql("select c.id from product_change c join product p on p.id=c.product_id where p.title like 'Rol %' and c.status='pending' limit 1");
console.log("otro admin rechaza", corto(await P(`${A}/admin/agestyles/product-changes/${id}`, { decision: "reject", reason: "Falta la foto" }, admin)));
console.log("cat", corto(await P(N + "/vendor/agestyles/category-requests", { name: "Sombreros", reason: "Vendemos sombreros" }, moda.h))); console.log("dir", corto(await P(N + "/vendor/agestyles/subdomain", { name: "malecon", subdomain: "malecon" }, moda.h)));
const cu = await comprador("zoila"); const b = { name: "Tienda Zoila", description: "Una tienda nueva de prueba", public_email: cu.email }; await P(L + "/store/agestyles/store-application", b, cu.h); console.log("alta", corto(await P(L + "/store/agestyles/store-application/submit", b, cu.h)));
(await import("node:fs")).writeFileSync(process.env.T + "/zoila", cu.email);
Z
cd $T; node r1.mjs; cd - >/dev/null
tel tap Aprobar; sleep 4; tel foto x0; $T/u.sh 14; tel atras
ir "Solicitudes de categoría"; tel foto x1; $T/u.sh 30
ir Direcciones; tel foto x2; $T/u.sh 25
ir Avisos; tel foto x3; $T/u.sh 30
hoja h.jpg x0.jpg x1.jpg x2.jpg x3.jpg
