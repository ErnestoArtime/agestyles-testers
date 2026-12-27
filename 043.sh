. $T/f.sh
sec Moneda mo > /dev/null; y=$(tel ui | grep "^\*.* Las tiendas pueden fijar" | sed 's/.*\[877,\([0-9]*\) .*/\1/'); tel xy 937 $((y+35)); tel tap Guardar; sleep 3; tel ui | grep "fijar"
sec "Portada de la Tienda" po >/dev/null; tel tap "Añadir banner"; sleep 2; tel foto p1; u | head -40
sec "Tiendas del marketplace" ti >/dev/null; tel tap "Demo · Belleza"; sleep 4; tel foto t1; tel ui; tel baja 2; tel foto t2; tel ui | tail -25
hoja h.jpg p1.jpg t1.jpg t2.jpg
