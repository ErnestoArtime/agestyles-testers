tel tap "Realizar pedido"; sleep 8; tel foto a; tel ui | head -30
adm POST /admin/agestyles/delivery '{"mode":"distance","allow_store_prices":true,"currency":"usd","municipality_fees":{"Playa":4},"distance":{"base":1,"per_km":0.5,"max_km":20}}'
tel abre negocio; ir Cupones; tel foto b; tel ui | sed -n 5,20p
ir "Entrega a domicilio"; tel foto c; tel ui;
hoja h.jpg a.jpg b.jpg c.jpg
