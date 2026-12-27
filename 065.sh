tel campo 0 30000; bash $T/kb.sh; tel foto a1; tel tap Guardar || { tel baja 14; tel tap Guardar; }; sleep 3; tel foto a2; tel ui | tail -8
tel cierra tienda; tel abre tienda; sleep 3; tel campo 0 vestido; adb shell input keyevent 66; sleep 5; bash $T/kb.sh; tel ui | grep -i "CUP\|USD"; tel foto a3; tel tap "Vestido de lino, "|| tel tap "Vestido de lino"; sleep 5; tel ui | grep -i "CUP\|USD\|^\* [SMLX]"; tel foto a4
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
