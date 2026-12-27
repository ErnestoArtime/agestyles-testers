ti Belleza; bb; tel ui | grep -m3 Agregar; tel tap "Agregar Protector"; sleep 4; tel foto a; tail -3 $T/puerta.log;  tel ui | tail -16
S=$(cat /tmp/bel); D=$(dirname $(which tel)); node $D/envio.mjs $S 23.12 -82.40; tail -4 $T/puerta.log
