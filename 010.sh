base64 -d > $T/e2.sh <<'ZZ'
IyEvdXNyL2Jpbi9lbnYgYmFzaAojIGUyLnNoIGNvcnJlbyBjbGF2ZSA6IGVudHJhIGVuIE5lZ29j
aW8gY29uIGN1YWxxdWllciBjdWVudGEKYWRiIHNoZWxsIHBtIGNsZWFyIGNvbS5lYXZsYWJzLmFn
ZXN0eWxlcy5idXNpbmVzc2xhYiA+L2Rldi9udWxsCnRlbCBhYnJlIG5lZ29jaW87IHRlbCBlc3Bl
cmEgQ29udGludWFyIDIwOyB0ZWwgY2FtcG8gMCAiJDEiOyB0ZWwgY2FtcG8gMSAiJDIiOyB0ZWwg
dGFwIENvbnRpbnVhcjsgc2xlZXAgOAp0ZWwgdGFwICJEb27igJl0IGFsbG93IiA+L2Rldi9udWxs
IDI+JjEgfHwgdGVsIHRhcCAiRG9uJ3QgYWxsb3ciID4vZGV2L251bGwgMj4mMTsgc2xlZXAgMQo=
ZZ
chmod +x $T/e2.sh; c() { grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4; }
$T/e2.sh agestylesdevelop+demo-bodega@gmail.com $(c bodega); tel foto s0; $T/u.sh 20; tel tap "Demo · Bodega"; sleep 4; tel foto s1; $T/u.sh 20
adb shell am start -a android.intent.action.MAIN -c android.intent.category.HOME >/dev/null
tel abre tienda; sleep 3; tel foto b0; $T/u.sh 45; tel tap Tiendas; sleep 4; tel foto b1; $T/u.sh 30
hoja h.jpg s0.jpg s1.jpg b0.jpg b1.jpg
