tel ui | grep "F"; tel campo 2 ""; adb shell input keyevent 67 67 67 67; tel escribe 25; bash $T/kb.sh; tel tap "Guardar cambios"; sleep 5; tel foto a1; tel ui
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select description,status from product order by created_at desc limit 1"
hoja a.jpg a1.jpg
