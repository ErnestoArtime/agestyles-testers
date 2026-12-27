adm POST /admin/agestyles/delivery '{"mode":"municipality","allow_store_prices":true,"currency":"usd","municipality_fees":{"Playa":4,"Plaza de la Revolución":2,"Centro Habana":3},"distance":{"base":1,"per_km":0.5,"max_km":20}}'
adm POST /admin/agestyles/delivery/options '{}'
ir Resumen 2; ir "Entrega a domicilio"; tel foto a; tel ui; tel tap "Usar mis propios" 1; sleep 1; bb; tel foto b; tel ui
hoja h.jpg a.jpg b.jpg
