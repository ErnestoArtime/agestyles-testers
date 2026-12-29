irA(){ tel tap "Abrir menú" ; sleep 1; tel tap "$1" ${2:-0} || { tel baja; tel tap "$1"; }; sleep 3; }
q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
irA Resumen; tel foto r1
tel tap "Pagos por verificar"; sleep 2; tel foto r2; tel ui | sed -n 1,4p
irA Pedidos; tel foto p1; tel ui
tel baja 2; tel foto p2; tel baja 2; tel foto p3; tel ui
echo ---BUSCA
tel sube 6; tel baja 3; tel ui | grep "F "
tel campo 0 "Maria"; sleep 3; tel atras; tel foto p4; tel ui | grep -iE "pedidos|coincid|#" 
tel campo 0 "maria-elena"; sleep 3; tel foto p5; tel ui | grep -iE "pedidos|coincid|#"
