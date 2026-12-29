tel tap "Añadir cliente"; sleep 2; tel campo 0 "Rosa Marti"; tel campo 1 "52223333"; tel campo 2 "Talla S"; sleep 1; tel foto a; tel tap "Guardar cliente"; sleep 5; tel foto b; tel ui | sed -n 5,30p
bash "$T/entra2.sh" moda-gestor; tel foto c; tel ui; tel tap Pedidos 0; sleep 4; tel tap "Ver Pedido #19"; sleep 4; tel baja 4; tel foto d; tel ui
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
