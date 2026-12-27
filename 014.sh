sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
K="x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001"
echo "--- punto nuevo con texto propio"; tel xy 300 1900; sleep 5; tel baja 1; tel foto 1; tel ui | grep -E "F |El punto|Usar esta|Dejar|^  Calle"
tel tap "Dejar la mía"; tel sube 1; sleep 1; tel ui | grep "F " | head -1
echo "--- sugerencias al escribir"; tel tap "Calle 29"; for i in 1 2 3; do adb shell input keyevent 123; tel borra 30; done; tel escribe "calle 23 vedado"; sleep 5; tel foto 2; tel ui | grep "^\* Usar"
adb shell input keyevent 111; tel tap "Usar Calle"; sleep 2; tel ui | grep "F " | head -2
echo "--- ocultar y guardar"; tel tap "Mostrar la ubicación exacta" 1 || (tel baja; tel tap "Mostrar la ubicación exacta" 1); sleep 1; tel foto 3
for i in $(seq 8); do tel ui | grep -q "Guardar información" && break; tel baja; done; tel tap "Guardar información"; sleep 5; tel foto 4
echo publico:; curl -s -H "$K" "http://127.0.0.1:8787/store/sellers?limit=20&fields=name,metadata" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['sellers']:
  i=(s.get('metadata') or {}).get('agestyles_info')
  if i: print(s['name'],{k:(v[:24]+'…' if k=='private_place' else v) for k,v in i.items() if k in('location','location_public','address','private_place')})"
id=$(sql "select id from seller where handle like '%moda%'"); curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/store-info?seller_id=$id" | head -c 700; echo; curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/store-directory" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['stores']: print(s['name'],s['municipality'],s['location'],bool(s['logo']))"
