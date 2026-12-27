tel tap Inventario; sleep 3; tel ui | sed -n 5,9p
entra.sh electrohogar-almacen; tel tap Inventario; sleep 5; tel foto a1; tel ui | grep "SKU" -B1 | head -6
adb shell cmd uimode night yes; adb shell settings put system font_scale 1.3; entra.sh moda-malecon; tel tap Más; sleep 2; tel foto a2; tel tap "Equipo y permisos"; sleep 4; tel foto a3; tel ui | grep -i "pendiente\|invit" ; tel atras; tel tap "Operación"; tel tap "Configurar tienda"; sleep 1; tel baja 1; tel tap "Moneda y tasa"; sleep 4; tel foto a4
adb shell cmd uimode night no; adb shell settings put system font_scale 1.0
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
