. $T/f.sh; mkdir -p x
for i in $(seq 36); do grep -q "compras" $T/s15.log && break; sleep 8; done; cat $T/s15.log
q "select count(*) from \"order\" o join customer c on c.id=o.customer_id where c.email='luis@lab.example'"
tel cierra tienda; tel abre tienda; tel tap Cuenta; sleep 4; tel baja 1; tel tap "Cerrar sesión"; sleep 6; tel tap Cuenta; sleep 2; tel tap "Iniciar sesión" 0; sleep 3; tel ui | grep "F "; tel campo 0 "luis@lab.example"; tel campo 1 "Laboratorio-2026"; kb; tel tap "Iniciar sesión" 1; sleep 8; tel tap "Ver todos"; sleep 5; tel foto m0; grep "order-groups" $T/puerta.log | tail -2 | cut -c1-120
tel baja 12; tel foto m1; tel ui | grep "Pedido #" | tail -3
hoja h.jpg m0.jpg m1.jpg
