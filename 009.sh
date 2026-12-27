D=$(dirname $(which tel))
cat > $D/bb <<'E'
#!/usr/bin/env bash
# bb [n] : baja por el margen (no toca mapas)
for i in $(seq ${1:-1}); do adb shell input swipe 45 1900 45 700 500; sleep .9; done
E
sed -i 's/tel baja; done; echo/bb; done; echo/' $D/busc; chmod +x $D/bb; cat $D/busc
tel foto m0; adb shell input swipe 540 2100 540 1700 500; sleep 1; tel foto m1
bb; tel foto a; tel ui; bb 2;  tel ui | tail -8; tel tap "Guardar informaci"; sleep 3; tel foto b; tel ui; tail -2 $T/puerta.log; tel sube 8; tel foto c
hoja h.jpg m0.jpg m1.jpg a.jpg b.jpg c.jpg
