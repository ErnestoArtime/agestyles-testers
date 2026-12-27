ir Productos; tel tap "Bloques de"; sleep 4; tel foto a; tel ui | grep -E '^\*|permis'; tel atras
ir "Agotados y avisos"; tel ui | grep -i "muñeca"; tel xy 1560 430; tel ui | grep -iE '^\*.*muñ|aviso' | head; 
entra.sh electrohogar-almacen; ir Inventario; tel tap "Registrar alta" 0; sleep 3; tel foto b; tel ui | sed -n 1,20p; tail -3 $T/puerta.log | cut -c1-220
hoja h.jpg a.jpg b.jpg
