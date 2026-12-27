c() { grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4; }
cat > $T/q.mjs <<'Z'
import * as l from "./lib.mjs"; const { A, P, admin, belleza, corto } = l; console.log(corto(await P(A + "/admin/agestyles/plans", { action: "assign", seller_id: belleza.id, plan_id: "pro", ends_at: "2027-06-01" }, admin)));
Z
cd $T; node q.mjs; cd - >/dev/null
$T/e2.sh conta-moda@lab.example Laboratorio-2026; tel tap Pedidos; sleep 4; tel tap "Nuevo pedido manual"; sleep 5; tel foto A1; $T/u.sh 16; tel atras; tel tap Más; tel tap Comisiones; sleep 5; tel foto A2; $T/u.sh 20
$T/e2.sh "$(cat $T/zoila)" Laboratorio-2026; tel foto A3; $T/u.sh 25; tel tap Más; tel tap "Compartir" >/dev/null; sleep 1
$T/e2.sh agestylesdevelop+demo-belleza@gmail.com $(c belleza); tel tap Más; tel tap "Cuenta, Plan"; tel baja 1; tel tap "Mi plan"; sleep 5; tel foto A4; $T/u.sh 40
hoja h.jpg A1.jpg A2.jpg A3.jpg A4.jpg
