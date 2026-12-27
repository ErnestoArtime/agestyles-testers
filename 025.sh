tel tap "Ir a pagar"; sleep 5; tel foto 1; tel ui | head -60; tel baja; tel foto 2; tel ui | grep -E "F |^\*" | head -30
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg
