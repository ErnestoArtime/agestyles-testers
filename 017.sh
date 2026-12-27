base64 -d > $T/e2.sh <<'ZZ'
IyEvdXNyL2Jpbi9lbnYgYmFzaAojIGUyLnNoIGNvcnJlbyBjbGF2ZSA6IGVudHJhIGVuIE5lZ29j
aW8gY29uIGN1YWxxdWllciBjdWVudGEKYWRiIHNoZWxsIHBtIGNsZWFyIGNvbS5lYXZsYWJzLmFn
ZXN0eWxlcy5idXNpbmVzc2xhYiA+L2Rldi9udWxsCnRlbCBhYnJlIG5lZ29jaW87IHRlbCBlc3Bl
cmEgQ29udGludWFyIDIwOyB0ZWwgY2FtcG8gMCAiJDEiOyB0ZWwgY2FtcG8gMSAiJDIiOyB0ZWwg
dGFwIENvbnRpbnVhcjsgc2xlZXAgOAp0ZWwgdGFwICJEb27igJl0IGFsbG93IiA+L2Rldi9udWxs
IDI+JjEgfHwgdGVsIHRhcCAiRG9uJ3QgYWxsb3ciID4vZGV2L251bGwgMj4mMTsgc2xlZXAgMQo=
ZZ
cat > $T/y.mjs <<'Z'
import * as l from "./lib.mjs"; const { N, P, L, moda, corto, api, comprador, persona } = l; const u = `${N}/vendor/sellers/${moda.id}/members`;
const i = await P(u, { email: "real@lab.example", role_id: "role_seller_support" }, moda.h); const cu = await comprador("intrusa"); const t = (await P(api + "/auth/member/emailpass", { email: cu.email, password: "Laboratorio-2026" })); console.log("compradora entra como member", t.s);
console.log("aceptar con OTRO correo:", corto(await P(N + "/vendor/members/invites/accept", { invite_token: i.d.member_invite.token, first_name: "Intrusa" }, { authorization: `Bearer ${t.d.token}` })));
const k = await P(u, { email: cu.email, role_id: "role_seller_support" }, moda.h); console.log("compradora invitada acepta:", corto(await P(N + "/vendor/members/invites/accept", { invite_token: k.d.member_invite.token, first_name: "Comp" }, { authorization: `Bearer ${t.d.token}` })), (await persona(cu.email)).ms.length);
Z
cd $T; node y.mjs; cd - >/dev/null
$T/e2.sh admin@lab.example Laboratorio-2026
ir() { tel xy 74 206; sleep 1.5; tel tap "$1" ; sleep 5; }
tel xy 74 206; sleep 1; tel baja 1; tel foto m0; $T/u.sh 60 | tail -14; tel tap Mantenimiento; sleep 4; tel foto m1; $T/u.sh 30; tel tap "Activar mantenimiento"; sleep 2; tel foto m2; $T/u.sh 12
hoja h.jpg m0.jpg m1.jpg m2.jpg
