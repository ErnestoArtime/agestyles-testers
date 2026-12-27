P=$(grep "demo-moda-malecon@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
adb shell cmd uimode night yes; adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
# una segunda tienda para la misma persona, para ver el selector
sql "insert into seller_member (id,seller_id,member_id,role_id,is_owner,created_at,updated_at) select 'selmem_lab2',(select id from seller where handle like '%bodega%'),member_id,role_id,is_owner,now(),now() from seller_member where seller_id=(select id from seller where handle like '%moda%') and is_owner limit 1" 
sleep 1; tel abre negocio; tel campo 0 agestylesdevelop+demo-moda-malecon@gmail.com; tel campo 1 "$P"; tel tap Continuar; sleep 7; tel foto 1; tel ui | head -14
tel tap "Demo · Moda"; sleep 6; tel tap Productos; sleep 5; tel tap "Guayabera"; sleep 4; tel foto 2; tel tap "Editar producto"; sleep 4; tel foto 3
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg
