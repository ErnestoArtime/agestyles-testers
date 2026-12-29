export PATH="$LAB/agestyles/lab:$PATH"
fin=$(( $(date +%s)+385 )); mal=0; tot=0; i=0
# arranque en frío, entrada nueva y primera ficha: la situación en que se vio
while [ $(date +%s) -lt $((fin-45)) ]; do i=$((i+1)); adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; entra.sh moda-malecon >/dev/null; tel tap Productos >/dev/null; [ $((i%2)) = 0 ] && sleep 3
 tel tap "Blusa de algodón" || continue; sleep 2; tel foto x$i; u=$(tel ui); s=$(echo "$u" | grep -m1 -o "DEMO-MODA-MALECON-[A-Z-]*"); tot=$((tot+1)); echo "$i $(echo "$u" | grep -o '[0-9] de 5') $s"
 case "$s" in *BLUSA*) rm x$i.jpg;; *) mal=$((mal+1)); echo "MAL"; echo "$u" | head -30; tel tap "Añadir una unidad de S"; tel foto y$i; tel ui | grep -E "F |Guardar|DEMO"; break;; esac; done
echo "mal $mal de $tot"
