sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel xy 376 1640; sleep 5; tel foto 1; tel ui | grep -E "F |punto|Direcci|Quitar" 
echo "--- segundo punto (auto se sustituye)"; tel xy 640 1800; sleep 5; tel ui | grep -E "F |El punto|Usar esta|Dirección tomada"
echo "--- escribir a mano y mover"; tel campo 0 " apto 5"; adb shell input keyevent 111; sleep 3; tel foto 2; tel ui | grep -E "^\* Usar |F "
