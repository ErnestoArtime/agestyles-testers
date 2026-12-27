tel tap "Añadir variante"; sleep 4; tel foto a1; tel ui | tail -9; tel tap "Retirar variante XL"; sleep 1; tel sube 2; tel campo 0 " roja"; bash $T/kb.sh; tel tap "Guardar cambios"; sleep 5; tel foto a2; tel ui | sed -n 1,40p
sleep 3; tel abre tienda; tel tap "Catálogo"; sleep 3; tel campo 0 guayabera; bash $T/kb.sh; adb shell input keyevent 66; sleep 5; tel ui | grep -i guaya; tel foto a3
hoja a.jpg a1.jpg a2.jpg a3.jpg
