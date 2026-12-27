. $T/f.sh
tel tap Cerro; sleep 1; tel ui | grep "F \|Municipio"
red 0 503; tel tap Continuar; sleep 3; tel foto d1; red 3000 0
adb shell "input tap 540 2240; input tap 540 2240"; sleep 2; tel foto d2; sleep 16; tel foto d3; tel ui
red 0 0; tail -8 $T/puerta.log | cut -c1-120
hoja a.jpg d1.jpg d2.jpg d3.jpg
