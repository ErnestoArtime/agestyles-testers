R=$(q "select id from seller where handle like 'flores%'")
q "select 'opciones',count(*) from fulfillment_shipping_option_seller_seller where seller_id='$R'"; q "select 'almacenes',count(*) from stock_location_stock_location_seller_seller where seller_id='$R'"
tel cierra negocio; adb shell settings put system font_scale 1.3; sleep 1; tel abre negocio; tel tap "Abrir menú"; tel foto a; bb 2; tel foto b; tel atras; ir "Información de la tienda"; tel foto c; ir "Más opciones"; tel foto d; adb shell settings put system font_scale 1.0
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
