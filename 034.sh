. $T/h.sh
tel tap "Importar filas"; sleep 8; tel baja 2; tel foto x1; tel ui | tail -8
sq "select p.title,p.status,(select count(*) from offer o join product_variant v on v.id=o.variant_id where v.product_id=p.id) from product p where p.title ilike '%playa%' or p.title ilike 'vestido%'"
sq "select status,created_by from product_change order by created_at desc limit 3"
prods; tel tap "Vestido de lino"; sleep 6; tel foto x2; tel ui | sed -n 3,20p
