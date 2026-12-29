cat > $T/h.sh <<'H'
sq(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
teclado(){ adb shell dumpsys input_method | grep -q mInputShown=true && { adb shell input keyevent 4; sleep 1; }; }
c(){ tel campo "$1" "$2"; teclado; }
H
. $T/h.sh
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
P=$(grep "demo-moda-malecon@" "$T/cuentas.txt" | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
tel abre negocio; tel campo 0 "agestylesdevelop+demo-moda-malecon@gmail.com"; tel campo 1 "$P"; tel tap "Mantener mi sesi"; tel tap Continuar; sleep 7
tel tap Productos; sleep 3; tel tap "Nuevo producto"; sleep 4
tel tap "la foto de portada"; sleep 4; tel xy 177 1586; sleep 2; tel tap CROP; sleep 6
c 0 "Camiseta roja prueba"; tel tap "Elegir categor"; sleep 2; tel baja 1; tel foto c3; tel ui
