base64 -d > $T/e2.sh <<'ZZ'
IyEvdXNyL2Jpbi9lbnYgYmFzaAojIGUyLnNoIGNvcnJlbyBjbGF2ZSA6IGVudHJhIGVuIE5lZ29j
aW8gY29uIGN1YWxxdWllciBjdWVudGEKYWRiIHNoZWxsIHBtIGNsZWFyIGNvbS5lYXZsYWJzLmFn
ZXN0eWxlcy5idXNpbmVzc2xhYiA+L2Rldi9udWxsCnRlbCBhYnJlIG5lZ29jaW87IHRlbCBlc3Bl
cmEgQ29udGludWFyIDIwOyB0ZWwgY2FtcG8gMCAiJDEiOyB0ZWwgY2FtcG8gMSAiJDIiOyB0ZWwg
dGFwIENvbnRpbnVhcjsgc2xlZXAgOAp0ZWwgdGFwICJEb27igJl0IGFsbG93IiA+L2Rldi9udWxs
IDI+JjEgfHwgdGVsIHRhcCAiRG9uJ3QgYWxsb3ciID4vZGV2L251bGwgMj4mMTsgc2xlZXAgMQo=
ZZ
chmod +x $T/e2.sh; $T/e2.sh conta-moda@lab.example Laboratorio-2026
tel ui | head -40; tel foto c1
for t in Productos Inventario Pedidos Más; do tel tap $t; sleep 4; tel foto c_$t; echo "== $t"; tel ui | head -45; done
hoja c.jpg c1.jpg c_Productos.jpg c_Inventario.jpg c_Pedidos.jpg; tel fallos | tail -5
