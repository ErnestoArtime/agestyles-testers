entra.sh moda-malecon
tel tap Inventario; sleep 7; tel foto a1; tel ui | head -40
tel tap Productos; sleep 5; tel tap "Vestido de lino"; sleep 5; tel baja 1; tel foto a2; tel ui | grep -iE "existencias|unidad|quedan" | head
tel tap "Añadir una unidad de XL"; tel tap "Añadir una unidad de XL"; tel foto a3; tel ui | grep -E "de 5|Guardar|Cancelar"
adb shell input swipe 900 1300 150 1300 300; sleep 1; tel ui | grep -c "Vestido de lino"
tel tap "Guardar existencias"; sleep 5; tel foto a4; tel ui | grep -iE "guardad|Existencias de|[0-9] de 5"
tel tap "Existencias de S"; sleep 2; tel foto a5; adb shell input text 7; sleep 1; tel foto a6; tel atras; sleep 1; tel ui | grep -E "Guardar|Existencias de S"; tel tap "Guardar existencias"; sleep 5; tel ui | grep -iE "guardad|Existencias de S"
tel tap Cerrar 1; tel tap Más; sleep 2; tel tap "Preferencias de avisos"; sleep 4; tel baja 3; tel foto a7; tel tap "Queda 1"; sleep 3; tel foto a8; tel ui | grep -iE "avisamos|queda"
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg; hoja h2.jpg a5.jpg a6.jpg a7.jpg a8.jpg; tel fallos
