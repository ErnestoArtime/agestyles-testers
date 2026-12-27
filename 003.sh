# u: texto compacto de la pantalla sin repetidos
u(){ tel ui | awk '{l=$0; sub(/ \[[^][]*\]$/,"",l); t=l; sub(/^[*F!+ ]+/,"",t); if(!(t in v)){v[t]=1; m=l; sub(t".*","",m); printf "%s | ", l}} END{print ""}' | sed 's/  */ /g'; }
sql(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
f(){ tel foto $1; }
cp ../*/ . 2>/dev/null; pwd; ls ..|head
tel tap "Buscar productos"; tel escribe "lapices"; sleep 3; tel ui | head -40; f b1
tel borra 10; tel escribe "zapatiya"; sleep 4; u; f b2
tel borra 10; tel escribe "mochla"; sleep 4; u; f b3
tel borra 10; tel escribe "xyzqw"; adb shell input keyevent 66; sleep 4; u; f b4
hoja h.jpg b1.jpg b2.jpg b3.jpg b4.jpg
sql "select title, handle from product where deleted_at is null and status='published'"
sql "select display_name,amount,currency_code,count(*) from product p join product_variant v on v.product_id=p.id join offer o on o.variant_id=v.id limit 1" 2>&1 | head -5
sql "select name,handle,logo,status from seller"
