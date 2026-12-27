. $T/ir.sh
tel baja 3; tel foto B1; $T/u.sh 40 | tail -24
cat > $T/ad.mjs <<'Z'
import * as l from "./lib.mjs"; const { A, L, P, admin, api, corto } = l; const e = "admin9@lab.example", password = "Laboratorio-2026"; const r = await P(api + "/auth/customer/emailpass/register", { email: e, password }); await P(L + "/store/customers", { email: e, first_name: "Nueve", last_name: "Admin" }, { authorization: `Bearer ${r.d.token}` }); console.log(corto(await P(A + "/admin/agestyles/people", { action: "grant_admin", email: e }, admin)));
Z
cat > $T/ad2.mjs <<'Z'
import * as l from "./lib.mjs"; const { A, P, admin, corto } = l; console.log("quitar", corto(await P(A + "/admin/agestyles/people", { action: "revoke_admin", email: "admin9@lab.example" }, admin)));
Z
cd $T; node ad.mjs; cd - >/dev/null; $T/e2.sh admin9@lab.example Laboratorio-2026; $T/u.sh 4; cd $T; node ad2.mjs; cd - >/dev/null
ir Tiendas; $T/u.sh 8; tel tap "Tienda Zoila"; sleep 4; tel foto B2; $T/u.sh 20; tel tap Aprobar; sleep 2; tel tap Confirmar; sleep 5; tel foto B3; $T/u.sh 8
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select status from seller where name='Tienda Zoila'"
tel cierra negocio; tel abre negocio; sleep 3; tel foto B4; $T/u.sh 8
hoja h.jpg B1.jpg B2.jpg B3.jpg B4.jpg
