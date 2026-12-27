for p in "Diseño de mi tienda:a" "Portada de mi tienda:b" "Secciones de mi tienda:c" "Solicitar categoría:d"; do bash $T/ir.sh "${p%%:*}" "${p##*:}" 1; done
hoja h1.jpg aa.jpg ab.jpg ba.jpg bb.jpg; hoja h2.jpg ca.jpg cb.jpg da.jpg db.jpg
