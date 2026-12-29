q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "select id,name,status,handle from seller"
q "select count(*),status from \"order\" group by 2"
q "select display_id,status,email from \"order\" order by 1 limit 20"
q "select count(*),status from product group by 2"
q "\dt" | cut -d'|' -f2 | grep -iE "agestyles|seller|change|audit|promotion" | tr '\n' ' '
cut -c1-160 $T/cuentas.txt
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
tel abre negocio; tel campo 0 "admin@lab.example"; tel campo 1 "Laboratorio-2026"; tel tap Continuar; sleep 8
tel foto a1; tel ui
tel baja 1; tel foto a2; tel baja 2; tel foto a3; tel ui
tel sube 4; tel tap "Abrir menú"; tel foto m1; tel ui
