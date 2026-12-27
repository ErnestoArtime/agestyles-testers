tel tap "Añadir variante"; sleep 3; tel foto a1; tel ui | tail -9
tel campo 1 "Pantalon de mezclilla azul, corte recto"; bash $T/kb.sh; tel campo 2 "abc"; bash $T/kb.sh; tel campo 3 "5"; bash $T/kb.sh; tel tap "Guardar cambios"; sleep 4; tel foto a2
tel ui | grep "F"
hoja a.jpg a1.jpg a2.jpg
