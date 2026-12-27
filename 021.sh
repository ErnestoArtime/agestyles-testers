tel tap Hanes; tel campo 0 "Camisa de prueba lab"; tel atras; sleep 1; tel tap "Categoría: Elegir"; sleep 1; tel ui | grep F; tel campo 1 "hombre"; sleep 1; tel tap "Moda › Moda hombre" || tel tap "Moda hombre"; sleep 3; tel foto a; tel atras; sleep 1; tel ui; tel foto b; tel baja; sleep 1; tel foto c; tel ui | sed -n 4,60p
hoja h.jpg a.jpg b.jpg c.jpg
