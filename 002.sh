irA(){ tel tap "Abrir menú" ; sleep 1; tel tap "$1"; sleep 3; }
tel tap "Tiendas"; sleep 3; tel foto t1; tel ui | head -40
tel tap "Demo · Bodega"; sleep 3; tel foto t2; tel ui; tel baja; tel foto t3; tel ui | tail -25
tel sube 2
tel tap Suspender; sleep 1; tel foto t4; tel campo 0 "Vendio articulos no permitidos"; tel atras; tel tap Confirmar; sleep 4; tel foto t5; tel ui | head -30
tel tap "Demo · Bodega"; sleep 3; tel foto t6; tel ui | head -30; tel tap Reactivar; tel tap Confirmar; sleep 4; tel foto t7
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select name,status,status_reason from seller; select event_code,recipient_type,left(params::text,120) from agestyles_notification order by created_at desc limit 12"
