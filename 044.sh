. $T/f.sh
tel cierra tienda; tel abre tienda; sleep 6; tel campo 0 "champu"; kb; sleep 5; tel foto i0; tel ui | grep "Pedir\|Agregar"; grep "sellers" $T/puerta.log | tail -4 | cut -c1-200; tel tap "Agregar" ; sleep 4; tel foto i1; tel ui | grep -i "carrito\|pedir" | head
tel tap Cerrar 1; tel tap "Borrar búsqueda"; tel campo 0 "galletas"; kb; sleep 4; tel tap "Agregar Galletas"; sleep 3; tel tap Carrito; sleep 3; tel ui | grep Aumentar
l=$(tel ui | grep "Aumentar" | tail -1 | grep -o '\[[0-9]*,[0-9]*' | tr -d '['); x=$(( ${l%,*}+45 )); y=$(( ${l#*,}+45 )); adb shell "input tap $x $y; input tap $x $y; input tap $x $y; input tap $x $y; input tap $x $y"; tel foto i2; sleep 4; tel foto i3
adb shell settings put system font_scale 1.3; adb shell wm size 720x1280; adb shell wm density 320; adb shell cmd uimode night yes; tel cierra tienda; tel abre tienda; sleep 4; tel tap Carrito; sleep 3; tel foto i4; tel baja 2; tel foto i5
hoja h.jpg i0.jpg i1.jpg i2.jpg i3.jpg; hoja h2.jpg i4.jpg i5.jpg
