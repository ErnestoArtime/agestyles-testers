. $T/f.sh
tel tap "Ver catálogo"; sleep 2; tel campo 0 "sombrero"; sleep 5; kb; tel tap Agregar; sleep 4; tel foto a0; tel ui | grep -i "agregar\|carrito" 
tel tap Carrito; sleep 2; tel tap "Ir a pagar"; sleep 4; tel foto a1; tel ui
hoja h.jpg a0.jpg a1.jpg
