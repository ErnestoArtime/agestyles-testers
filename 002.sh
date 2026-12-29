sq(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
sq "\dt" | grep -iE 'attr|product|offer|invent' | cut -d'|' -f2 | tr '\n' ' '
sq "select id,name,is_variant_axis,is_active from product_attribute limit 20"
cat $LAB/agestyles/lab/api.sh | head -30; docker ps --format '{{.Names}} {{.Ports}}'; ss -ltn | awk '{print $4}'
tel tap "Nuevo producto"; sleep 3; tel foto nuevo1; tel ui; tel baja; tel foto nuevo2; tel baja; tel foto nuevo3; tel ui; tel baja 2; tel foto nuevo4; tel ui
