bash $T/ir.sh Mantenimiento a; tel tap "Activar mantenimiento"; sleep 1; tel foto a1; tel atras; tel tap "Mantenimiento" ; sleep 1; tel foto a2; tel atras; adb shell cmd uimode night yes; sleep 2; tel foto a3; bash $T/ir.sh "Moneda" m; bash $T/ir.sh "Tiendas" t; tel tap "Demo · Moda"; sleep 3; tel foto a4; tel ui | head -40
hoja h1.jpg a1.jpg a2.jpg ma.jpg a4.jpg
