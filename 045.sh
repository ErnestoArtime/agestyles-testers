. $T/f.sh
tel tap Baja; sleep 3; tel foto a; tel tap "7 días"; tel tap Ajuste; sleep 3; tel ui | sed -n 22,40p; tel tap "Exportar movimientos"; sleep 5; tel foto b; tel ui | head -20; adb logcat -d | grep -i "csv" | tail -3
tel atras; sleep 1; tel atras; sleep 2; tel foto c; tel tap "Historial de"; sleep 3; tel foto d; tel ui | sed -n 5,12p
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
