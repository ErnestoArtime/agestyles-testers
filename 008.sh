tel tap "Calzado Yanet, Pend"; sleep 3; tel foto a1; tel ui | grep '\*' | tail; tel tap "Aprobar"; sleep 2; tel ui | grep '\*' | tail -5; tel foto a2; tel tap "Aprobar" ; sleep 3; tel foto a3
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select name,status from seller where name like 'Calz%'"
hoja a.jpg a1.jpg a2.jpg a3.jpg
