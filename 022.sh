pon 0 "menos3"; tel tap "Monto (USD)"; pon 1 3; bb; f=$(tel ui | grep '^.F' | grep -n "2026-12-31" | cut -d: -f1); pon $f 1;tel ui | grep '^.F';  tel tap "Crear cupón"; sleep 2; tail -1 $T/puerta.log
tel abre tienda; tel foto t0; tel ui | grep '^\*' | head; ti Belleza; bb; tel tap "Agregar"; sleep 3; tel foto t1; tel ui | grep '^\*'; tel tap Carrito; sleep 4; tel foto t2; tel ui
hoja h.jpg t0.jpg t1.jpg t2.jpg
