tel tap Cerrar; sleep 2; tel tap Resumen; sleep 3; tel ui | grep -i "pedido"; tel foto a0
tel tap Pedidos; sleep 3; tel tap "Ver Pedido #3"; sleep 4; tel baja 3; tel tap "Iniciar preparación"; sleep 6; tel baja 3; tel ui | tail -25; tel foto a1; bash $T/st.sh | head -4
hoja a.jpg a0.jpg a1.jpg
