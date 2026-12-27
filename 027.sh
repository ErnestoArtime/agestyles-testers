. $T/f.sh
tel xy 220 1396; sleep 2; tel foto k1; u | grep -i "escribe\|^\*"
y=$(tel ui | grep "F Nota para la tienda" | sed 's/.*\[[0-9]*,\([0-9]*\) .*/\1/'); tel campo 0 "Ya hay Juguetes"; tel foto kb; tel atras; tel tap "Rechazar" 2; sleep 4; tel foto k2; u | head -8
echo "-- existente"; tel tap Decidir 0; sleep 1; tel tap "Usar una existente"; sleep 1; u | grep "^\*"; tel tap "Indicar categoría"; sleep 1; u | grep -i elige; tel foto k3; 
hoja h.jpg k1.jpg kb.jpg k2.jpg k3.jpg
