echo 'c(){ tel campo "$1" "$2"; tel atras; }' >> $T/f.sh; . $T/f.sh
tel tap "Borrar búsqueda"; tel atras
tel cierra negocio; tel abre negocio
for i in 1 2; do tel tap "Abrir menú"; sleep 2; echo "menu $i"; tel ui | sed -n 5,9p; tel foto dr$i; tel atras; done
sec Codificadores cc >/dev/null
tel tap "Zapatos Lab: opciones"; tel tap "Añadir una subcategoría"; sleep 1; c 0 "Sandalias Dos"; c 1 "Una descripcion"; tel tap "Usa género"; tel tap "Crear categoría"; sleep 4
u | tail -12; tel foto a
tel tap "Sandalias Lab"; sleep 1; u; tel tap Editar; sleep 1; c 0 " Verano"; tel tap "Dentro de"; sleep 1; tel foto picker; u
hoja h2.jpg dr1.jpg dr2.jpg a.jpg picker.jpg
