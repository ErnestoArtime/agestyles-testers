cat >> $T/f.sh <<'E'
u(){ tel ui | grep -vE "Abrir menú|^  Administración de Age|Notificaciones \[|^\* .*Secciones de|^\*\+? ?(Categorías|Tallas|Marcas|Familias) \[|^  (Categorías|Tallas|Marcas|Familias|Codificador) "; }
E
. $T/f.sh
# drawer
tel tap "Abrir menú"; sleep 1; adb shell input swipe 400 700 400 1500 400; sleep 1; tel foto dr; tel ui | sed -n 5,9p; tel atras
# subcategoria con descripcion (teclado)
tel tap "Zapatos Lab: opciones"; sleep 1; tel foto opc; u
tel tap "Añadir una subcategoría"; sleep 1; tel campo 0 "Sandalias Lab"; tel campo 1 "Texto largo"; tel foto tecl; tel atras; u; tel tap "Usa género"; tel foto sub; tel tap "Crear categoría"; sleep 4; tel foto subok; u | tail -8
# editar
tel tap "Sandalias Lab: opciones"; sleep 1; u; tel tap Editar; sleep 1; tel campo 0 " Verano"; tel atras; tel foto edit; tel tap "Dentro de"; sleep 1; tel foto picker; u
hoja h.jpg dr.jpg opc.jpg tecl.jpg sub.jpg; hoja h2.jpg subok.jpg edit.jpg picker.jpg
