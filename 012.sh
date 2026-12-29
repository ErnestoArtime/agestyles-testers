. $T/ay.sh
tel cierra tienda; tel abre tienda; tel tap "Buscar productos"; tel escribe "sombrero"; sleep 3; k; tel tap "Sombrero de yarey, "; sleep 3; tel foto l0; tel ui | grep -iE "queda|agot|elige|talla"; tel tap "Agregar al carrito"; sleep 4
tel tap "Carrito"; sleep 2; tel tap "Código de cupón"; tel escribe "HOLA10"; k; tel tap "Aplicar"; sleep 2; tel foto l1; tel ui | grep -iE "cup"
tel tap "Ir a pagar"; sleep 5; tel tap "Lo recojo"; sleep 2; tel foto l2; tel ui; pon "Número de tel" "51234567"; tel foto l3; tel tap "Continuar"; sleep 6; tel foto l4; tel ui | grep -vE "Navigate|Paso"; tel tap "Ir al pago"; sleep 5; tel tap "Realizar pedido"; sleep 10; tel foto l5; tel ui
tel tap "Ver mis pedidos"; sleep 5; tel foto l6; tel ui | head -20
hoja h1.jpg l0.jpg l1.jpg l2.jpg l3.jpg l4.jpg l5.jpg l6.jpg; tel fallos
