# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
tel atras; sleep 2; tel tap "Abrir menú"; sleep 1; tel xy 400 1020; sleep 2; u; f c1; tel ui | grep -n Moda; tel tap "Moda"; sleep 3; u; f c2
tel atras; sleep 2; u | cut -c1-200; tel tap "Abrir menú"; sleep 1; tel xy 600 830; sleep 4; u; f t1; tel baja; f t2; hoja h.jpg c1.jpg c2.jpg t1.jpg t2.jpg; ls
