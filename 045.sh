v(){ tel ui | grep -iE "calzado|moda|pedido #|vestido|blusa|pantal|sombrero|guayab|USD|Todos,|^\* (Pedidos|Productos|Inventario),|Cargando|Actualiz" | cut -c1-120; }
for p in Resumen Productos Inventario Pedidos; do tel tap $p; sleep 4; echo "== $p"; v; tel foto p$p; done
echo "=== con red lenta, a Moda"; curl -s "http://127.0.0.1:8787/_lab?ms=4000"; tel tap Más; sleep 2; tel tap "Demo · Moda Malecón, "; sleep 1; tel tap Pedidos; echo "-- pedidos ya"; v; tel foto l1; sleep 7; v; tel tap Productos; echo "-- prod ya"; v; tel foto l2; sleep 6; tel tap Resumen; echo "-- resumen ya"; v; tel foto l3
curl -s "http://127.0.0.1:8787/_lab?ms=0"
hoja a.jpg pResumen.jpg pInventario.jpg pPedidos.jpg; hoja b.jpg l1.jpg l2.jpg l3.jpg
