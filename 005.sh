Q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
k(){ adb shell input keyevent 4; sleep 1; }
tel cierra tienda; tel abre tienda; tel tap "Carrito"; sleep 2; tel tap "Ir a pagar"; sleep 5
tel tap "Continuar"; sleep 2; tel foto e0; tel ui | grep -iE "escribe|selecc"
tel campo 0 "yaneisi@example.com"; k; tel campo 1 "Yaneisi"; k; tel campo 2 "Perez"; k; tel baja 1; tel ui | grep F
n=$(tel ui | grep -c "F Calle"); i=$(tel ui | grep "F" | grep -n "Calle" | cut -d: -f1); tel ui | grep -E "^\*F" > f.txt; cat f.txt
c=$(grep -n Calle f.txt | cut -d: -f1); tel campo $((c-1)) "Calle 23 451 entre J y K"; sleep 3; tel foto e1; k
tel tap "Municipio de La Habana, Sin"; sleep 2; tel foto e2; tel ui | head -30; tel tap "Plaza"; sleep 2
tel ui | grep -E "^\*F" > f.txt; c=$(wc -l < f.txt); tel campo $((c-1)) "51234567"; k; tel foto e3
tel tap "Continuar"; sleep 6; tel foto e4; tel ui
for i in 1 2 3; do tel ui | grep -iE "USD|Gratis" ; tel baja 1; done; tel foto e5; tel ui
hoja h1.jpg e0.jpg e1.jpg e2.jpg e3.jpg e4.jpg e5.jpg; tel fallos
