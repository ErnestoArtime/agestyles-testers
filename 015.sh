sq() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
sq "select column_name from information_schema.columns where table_name='member_invite'" | tr '\n' ' '; sq "select * from member_invite where email like 'nuevo%'"
grep -n "nuevo1\|aceptar-equipo" $T/api.log | tail -5 | cut -c1-300
cat > $T/x.mjs <<'Z'
import * as l from "./lib.mjs"; const { N, P, moda, corto, sql } = l; const u = `${N}/vendor/sellers/${moda.id}/members`;
const i = await P(u, { email: "cad@lab.example", role_id: "role_seller_support" }, moda.h); console.log(corto(i), Object.keys(i.d.member_invite), (i.d.member_invite.token ?? "").length);
sql(`update member_invite set expires_at=now()-interval '1 day' where email='cad@lab.example'`); console.log("volver a invitar a la caducada:", corto(await P(u, { email: "cad@lab.example", role_id: "role_seller_support" }, moda.h)));
const j = await P(u, { email: "agestylesdevelop+demo-bodega@gmail.com", role_id: "role_seller_accounting" }, moda.h); console.log("bodega", corto(j), "TOK", j.d.member_invite?.token); const k = await P(u, { email: "nuevo2@lab.example", role_id: "role_seller_accounting" }, moda.h); console.log("TOK2", k.d.member_invite?.token);
const { writeFileSync } = await import("node:fs"); writeFileSync(process.env.T + "/tk1", j.d.member_invite.token); writeFileSync(process.env.T + "/tk2", k.d.member_invite.token);
Z
cd $T; node x.mjs; cd - >/dev/null
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
adb shell "am start -a android.intent.action.VIEW -d 'agestyles-business-lab://aceptar-equipo?token=$(cat $T/tk2)'" | tail -2; sleep 12; tel tap "Don" ; sleep 1; tel foto i0; $T/u.sh 25
tel tap "Entrar al equipo"; sleep 1; tel foto i1; $T/u.sh 10
hoja h.jpg i0.jpg i1.jpg
