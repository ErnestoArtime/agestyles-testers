R=$(q "select id from seller where handle like 'flores%'"); D=$(dirname $(which tel))
tel xy 280 2050; tel escribe 12; tel ui | grep '^.F'; tel atras; sleep 1; k=$(tel ui | grep '^.F' | wc -l); tel campo $((k-1)) ""; tel borra 3; tel escribe 5; tel atras; tel ui | grep '^.F'; tel tap "Guardar cambios"; tel foto a0; sleep 5; tel foto a; tel ui | head -14; tail -8 $T/puerta.log | cut -c1-330
q "select 'opciones',count(*) from fulfillment_shipping_option_seller_seller where seller_id='$R'"; q "select 'almacenes',count(*) from stock_location_stock_location_seller_seller where seller_id='$R'"
node $D/envio.mjs $R 23.12 -82.40
hoja h.jpg a0.jpg a.jpg
