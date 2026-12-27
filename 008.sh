# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel tap Filtros; sleep 1; tel tap Restablecer; tel tap "Ver "; sleep 2
tel tap "Ordenar por"; tel tap "Precio: de mayor"; sleep 3; tel ui | grep USD; f o1
tel tap "Ordenar por"; tel tap "Más nuevos"; sleep 3; tel ui | grep USD
tel tap "Moda" ; sleep 1; tel tap "Abrir menú"; sleep 1; tel tap "Categorías"; sleep 2; u; f c1; tel tap "Moda"; sleep 3; u; f c2
tel tap "Abrir menú"; sleep 1; tel tap "Tiendas"; sleep 4; u; f t1; tel baja; f t2; hoja h.jpg c1.jpg c2.jpg t1.jpg t2.jpg
