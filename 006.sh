tel tap Cerrar 1; sleep 2; tel ui | grep -E "Vestido|rebaj|Rebaj|, Publicado"
q(){ tel ui | grep -E "^\*.*(, Publicado|Filtros|· |Todas|Ver )|Ningún"; }
echo "--- mujer"; tel tap "Moda mujer"; sleep 1; q; tel foto a
echo "--- hoja"; tel tap Filtros; sleep 1; tel ui | grep "^\*"; tel foto b
echo "--- talla XL"; tel tap XL; sleep 1; tel ui | grep -E "Ver |^\*\+"; tel foto c; tel tap "Ver "; sleep 1; q; tel foto d
echo "--- hombre + XL"; tel tap "Moda hombre"; sleep 1; q
echo "--- ficha dentro del filtro"; tel tap "Guayabera clásica"; sleep 3; tel ui | sed -n 1,6p; tel tap Cerrar 1; sleep 1
echo "--- quitar"; tel tap Filtros; sleep 1; tel tap "Quitar estos filtros"; tel tap "Ver "; sleep 1; tel tap Todas; sleep 1; q
echo "--- fallos negocio"; tel fallos
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
tel cierra negocio; tel abre tienda; sleep 6; tel foto t; tel ui | head -50
