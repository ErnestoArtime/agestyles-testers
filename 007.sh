cat > $T/dup.mjs <<'X'
import { readFileSync } from "node:fs";
const c = readFileSync(process.env.T + "/cuentas.txt", "utf8").trim().split("\n").map((l) => JSON.parse(l.slice(l.indexOf("{")))).find((x) => x.email.includes("demo-moda-malecon@"));
const K = { "x-publishable-api-key": "pk_1ab0000000000000000000000000000000000000000000000000000000000001", "content-type": "application/json" };
const { token } = await fetch("http://127.0.0.1:19081/auth/member/emailpass", { method: "POST", headers: K, body: JSON.stringify(c) }).then((r) => r.json());
const h = { ...K, authorization: "Bearer " + token }; const s = await fetch("http://127.0.0.1:19081/vendor/sellers", { headers: h }).then((r) => r.json()); h["x-seller-id"] = s.seller_members[0].seller?.id ?? s.seller_members[0].seller_id;
for (const n of [1, 2]) { const r = await fetch("http://127.0.0.1:8787/negocio/vendor/agestyles/products", { method: "POST", headers: h, body: JSON.stringify({ title: "Camiseta repetida", variants: [{ title: "Default" }] }) }); console.log(n, r.status, (await r.text()).slice(0, 300)); }
X
node $T/dup.mjs
