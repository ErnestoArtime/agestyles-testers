tel xy 938 1600; sleep 1; tel xy 938 1600; sleep 1; tel foto 1
for i in $(seq 14); do tel ui | grep -q "Guardar información" && break; adb shell input swipe 60 1700 60 700 300; sleep 1; done; tel tap "Guardar información"; sleep 5; tel foto 2
cat > $T/pub.sh <<'X'
K="x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001"
curl -s -H "$K" "http://127.0.0.1:8787/store/sellers?limit=20&fields=name,metadata" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['sellers']:
  i=(s.get('metadata') or {}).get('agestyles_info')
  if i: print('sellers  ',s['name'],{k:(v[:24]+'…' if k=='private_place' else v) for k,v in i.items() if k in('location','location_public','address','private_place')})"
curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/store-directory" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['stores']:
  if 'Moda' in s['name']: print('directorio',s['municipality'],s['location'])"
id=$(docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select id from seller where handle like '%moda%'")
curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/store-info?seller=$id" | head -c 420; echo
X
bash $T/pub.sh; grep -n "query\." $LAB/src/apps/commerce-api/src/api/store/agestyles/store-info/route.ts | head -4
echo "--- el equipo la sigue viendo"; tel cierra negocio; tel abre negocio; sleep 3; tel tap "Más"; tel tap "Configurar tienda"; tel tap "Información de la tienda"; sleep 5
for i in 1 2 3 4; do tel ui | grep -q "F Calle" && break; tel baja; done; tel ui | grep -E "F |Solo ven"
