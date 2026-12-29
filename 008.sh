cat > $T/ay.sh <<'S'
Q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
k(){ adb shell dumpsys input_method | grep -q "mInputShown=true" && adb shell input keyevent 4; sleep 1; }
# pon ETIQUETA TEXTO: escribe en el campo cuya pista empieza así
pon(){ for z in 1 2 3; do tel ui | grep -qE "^\*F $1" && break; tel baja 1; done; tel tap "$1"; sleep 1; tel escribe "$2"; sleep 1; k; }
S
. $T/ay.sh
tel tap "Ir a pagar"; sleep 5; tel ui | grep -E "\*F"; tel foto g0
pon "Correo" "yaneisi@example.com"; pon "Nombre" "Yaneisi"; pon "Apellido" "Perez"; pon "Calle, n" "Calle 23 451 e/ J y K"; 
tel baja 1; tel ui | grep -A3 "encontradas"; tel tap "Municipio de La Habana, "; sleep 2; tel campo 0 "Plaza"; sleep 1; k; tel tap "Plaza de la Rev"; sleep 2
pon "Número de tel" "51234567"; tel foto g1; tel ui | grep -E "\*F|Munic"
tel tap "Continuar"; sleep 7; tel foto g2; tel ui; tel baja 2; tel foto g3; tel ui | grep -vE "Navigate|Paso|^  [123] "
hoja h1.jpg g0.jpg g1.jpg g2.jpg g3.jpg; tel fallos
