. $T/f.sh
tel tap "Entrega a domicilio" 2;  sleep 1; tel foto a1; tel tap "Ir al pago"; sleep 6; tel foto a2; tel ui | sed -n 8,60p
tel tap "Ver los 3"; sleep 1; tel foto a3
tel baja 2; tel tap "gestor de venta"; sleep 1; tel ui | grep "F "; tel campo 0 "NOEXISTE"; kb; tel tap Aplicar; sleep 3; tel foto a4;  tel borra 10
tel campo 0 "demomoda"; kb; tel tap Aplicar; sleep 5; tel foto a5; tel ui | tail -25
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg a5.jpg
