. $T/f.sh
tel tap Aprobar; sleep 1; tel foto b1; tel ui | sed -n 3,8p; tel tap "Sí, aprobar pago"; sleep 5; tel foto b2; u | sed -n 2,3p
tel tap "Pago de Demo · Jug"; sleep 2; tel tap Rechazar; sleep 2; tel foto b3; tel ui | sed -n 3,6p; c 0 "No llego"; tel tap Rechazar; sleep 1; tel foto b4; tel ui | head -7; tel tap "Rechazar pago"; sleep 4; u | sed -n 2,3p; tel ui | grep Pagos
adb shell input swipe 200 490 900 490 300; sleep 1; tel tap "Tiendas (5)"; sleep 1; u | grep -A5 "Bodega\|Juguet" ; tel foto b6
node $T/ve.mjs | grep -i plan
hoja h.jpg b1.jpg b2.jpg b3.jpg b4.jpg b6.jpg
# cuenta doble en oscuro
adb shell cmd uimode night yes; entra.sh moda-malecon; tel tap "Abrir menú"; sleep 2; tel foto d1; tel tap Administración; sleep 1; tel foto d2; tel tap "Codificadores"; sleep 4; tel foto d3; tel tap "Secciones de Adm"; sleep 1; tel baja 2; tel foto d4; tel tap "Volver a"; sleep 3; tel ui | head -4; tel foto d5
hoja h2.jpg d1.jpg d2.jpg d3.jpg d4.jpg d5.jpg
