cat > $T/f.sh <<'E'
kb(){ adb shell dumpsys input_method | grep -q "mInputShown=true" && { adb shell input keyevent 4; sleep 1; }; true; }
q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
E
. $T/f.sh
ap(){ tel campo 0 "$1"; kb; tel tap Aplicar; sleep 1.5; tel foto $2; sleep 3; }
tel tap "Quitar la búsqueda"; tel tap Carrito; sleep 2; tel tap Quitar; sleep 3; tel foto e0
ap tope1 e1; tel borra 12; ap min60 e2; tel ui | grep "F "
tel tap "Quitar Vestido" 1; sleep 4; tel foto e3; tel ui | grep -iA1 "cup\|descuento\|total"
hoja h.jpg e0.jpg e1.jpg e2.jpg e3.jpg
