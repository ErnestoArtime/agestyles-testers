sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Editar producto"; sleep 4; tel baja
tel campo 0 " verde"; adb shell input keyevent 111; sleep 1; tel ui | grep "F "
echo "--- atras con cambios"; tel atras; tel foto 1; tel ui | tail -8; tel tap "Seguir editando"
echo "--- retirar XL y añadir"; tel tap "Retirar variante XL"; tel tap "Editar variante S"; tel baja; tel tap "Añadir variante"; sleep 4; tel foto 2; tel ui | tail -22
