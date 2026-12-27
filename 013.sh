curl -s "http://127.0.0.1:8787/store/agestyles/store-info?x=1" | head -c 300; docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select email,phone,metadata from seller where name like 'Calz%'" | head -c 1500
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "\dt" | cut -d'|' -f2 | tr '\n' ' '
tel atras; tel foto a1; tel ui | head -30; tel atras; sleep 2; tel tap Productos; sleep 5; tel foto a2; tel ui
hoja a.jpg a1.jpg a2.jpg
