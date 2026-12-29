Q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel abre tienda; tel foto a1; tel ui
tel tap "Buscar productos"; tel escribe "ropa"; sleep 3; tel foto a2; tel ui | head -40
adb shell input keyevent 111; tel borra 6; tel escribe "vestido lino"; sleep 3; tel foto a3
tel borra 14; tel escribe "bestido"; sleep 3; tel foto a4; tel ui | head -30
tel borra 9; sleep 2; adb shell input keyevent 4; sleep 1
tel tap "Filtros"; sleep 1; tel foto a5; tel ui; tel baja 1; tel foto a6; tel atras
hoja h1.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg a6.jpg
Q "select title,id from product limit 60"
tel fallos
