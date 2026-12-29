entra.sh moda-malecon
tel tap Productos; sleep 6; tel foto a1; tel ui | head -45
tel tap Filtros; sleep 1; tel foto a2; tel ui | head -30; tel atras
tel tap "Vestido de lino"; sleep 4; tel foto a3; tel ui | head -40
s() { adb shell input swipe $1 1300 $2 1300 ${3:-220}; sleep 2; tel ui | grep -E "[0-9]+ de [0-9]+"; }
echo "--- desliza a la 2"; s 900 150; tel foto a4
echo "--- atrás"; s 150 900
echo "--- roce"; s 600 520 400
echo "--- cinco seguidas"; for i in 1 2 3 4 5; do adb shell input swipe 900 1300 150 1300 160; sleep .5; done; sleep 2; tel ui | grep -E "[0-9]+ de [0-9]+"; tel foto a5
echo "--- flechas"; tel tap "Producto anterior"; tel tap "Producto anterior"; tel ui | grep -E "[0-9]+ de [0-9]+"; tel foto a6
echo "--- vertical"; tel baja 2; tel foto a7; s 900 150; tel foto a8
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg; hoja h2.jpg a5.jpg a6.jpg a7.jpg a8.jpg; tel fallos
