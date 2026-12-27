cat >> $T/f.sh <<'E'
nt(){ if adb shell dumpsys input_method | grep -q "mInputShown=true"; then tel atras; fi; }
pon(){ tel campo $1 "$2"; nt; }   # escribe y oculta teclado solo si está
mov(){ tel tap "Registrar otro movimiento"; sleep 1; tel tap "$1"; adb shell input swipe 540 1500 540 1000 300; sleep 1; pon ${3:-1} "$2"; [ -n "$4" ] && pon $((${3:-1}+1)) "$4"; tel tap "Registrar movimiento"; sleep 4; }
E
. $T/f.sh
tel abre negocio; tel xy 540 2250; sleep 5; pon 0 "ALGODON-4"; sleep 1
mov Ajuste 10 1 "Conteo semanal"; tel foto a; tel sube 1; sleep 3
mov Venta 1; tel foto b; tel sube 1; sleep 3
mov Alta 999999999999; tel foto c; tel sube 1; sleep 3;  grep inventory-mov $T/puerta.log | tail -4
tel tap "Ver todos los movimientos"; sleep 4; tel foto d; tel ui
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
