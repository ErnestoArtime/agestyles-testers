. $T/h.sh
tel sube 3; tel tap "Lo recojo"; sleep 2; tel ui | grep 'F '; tel foto o1
for i in "0 maria@lab.example" "1 Maria" "2 Perez"; do :; done
pon(){ l=$(tel ui | grep 'F ' | grep -m1 "$1"); [ -z "$l" ] && { echo "sin $1"; return; }; read x y w h <<<$(echo "$l" | sed -E 's/.*\[([0-9]+),([0-9]+) ([0-9]+)x([0-9]+)\]/\1 \2 \3 \4/'); adb shell input tap $((x+w/2)) $((y+h/2)); sleep 1; adb shell input text "$2"; sleep .5; teclado; }
declare -f pon >> $T/h.sh
pon "Correo" maria@lab.example; pon Nombre Maria; pon Apellido Perez; tel baja 1; pon "tel" 53512345; tel foto o2; tel ui | grep -E '^\*'; tel tap Continuar; sleep 5; tel foto o3; tel ui
