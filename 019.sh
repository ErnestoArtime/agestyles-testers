ir() { tel xy 74 206; sleep 1.5; tel tap "$1" >/dev/null || { tel baja 1; tel tap "$1"; }; sleep 5; }
declare -f ir > $T/ir.sh
ir "Pedidos del marketplace"; tel foto o0; $T/u.sh 60
tel baja 2; tel foto o1; $T/u.sh 40
hoja h.jpg o0.jpg o1.jpg
grep -v "GET 200\|POST 20" $T/puerta.log | tail -5 | cut -c1-200
