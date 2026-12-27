. $T/f.sh
tel tap "Invitaciones"; sleep 1; tel foto i2; u | head -20
sec "Tiendas del marketplace" x >/dev/null; tel tap "Demo · Belleza"; sleep 3; tel tap "Editar información pública"; sleep 4; c 1 "+53 5 000 0004"; sleep 1
for i in 1 2 3 4 5 6 7 8; do adb shell input swipe 25 2000 25 700 400; sleep .7; done; tel ui | tail -3;  tel tap Guardar; sleep 4; tel foto g2; grep "/info" $T/puerta.log | tail -1 | cut -c1-300
adb shell cmd uimode night yes; sleep 3
s(){ sec "$1" $2 >/dev/null; }
s "Resumen del marketplace" n1; s "Pedidos del marketplace" n2; s Usuarios n3; s Codificadores n4; tel tap "Moda: opciones"; sleep 1; tel foto n5; tel tap Borrar; sleep 1; tel foto n6; tel atras
s Planes n7; s Entregas n8; s "Avisos de Administración" n9; s "Portada de la Tienda" n10; s Mantenimiento n11; tel tap "Abrir menú"; sleep 2; tel foto n12; tel atras
hoja h1.jpg i2.jpg g2.jpg n1.jpg n2.jpg n3.jpg; hoja h2.jpg n4.jpg n5.jpg n6.jpg n7.jpg n8.jpg; hoja h3.jpg n9.jpg n10.jpg n11.jpg n12.jpg
