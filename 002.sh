tel tap "Abrir menú"; sleep 2; tel ui; tel foto menu; tel atras
tel tap Filtros; sleep 2; tel ui; tel foto filtros; tel baja; tel ui; tel foto filtros2; tel atras; sleep 1; tel ui | head -5
tel tap "Ordenar por"; sleep 1; tel ui; tel foto orden; tel atras
tel foto trasatras
hoja h.jpg a.jpg menu.jpg filtros.jpg filtros2.jpg orden.jpg
cat $(which hoja) | head -20
curl -s "http://127.0.0.1:8787/_lab"
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "\dt" | cut -d'|' -f2 | tr '\n' ' '
