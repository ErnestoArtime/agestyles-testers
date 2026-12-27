tel foto 0
for i in $(seq 6); do tel ui | grep -q "^\*.*Mostrar la ubicación exacta" && break; adb shell input swipe 60 1500 60 900 400; sleep 1; done
tel foto 1; tel ui | grep -E "F |Quitar|Mostrar|Solo ven|Ven tu"
xy=$(tel ui | grep "^\*.*Mostrar la ubicación" | grep -oE '\[[0-9]+,[0-9]+' | tr -d '[' | tr ',' ' '); set -- $xy; tel xy $(($1+60)) $(($2+35)); sleep 1; tel foto 2
for i in $(seq 14); do tel ui | grep -q "Guardar información" && break; adb shell input swipe 60 1700 60 700 300; sleep 1; done; tel tap "Guardar información"; sleep 5; tel foto 3
K="x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001"
curl -s -H "$K" "http://127.0.0.1:8787/store/sellers?limit=20&fields=name,metadata" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['sellers']:
  i=(s.get('metadata') or {}).get('agestyles_info')
  if i: print(s['name'],{k:(v[:24]+'…' if k=='private_place' else v) for k,v in i.items() if k in('location','location_public','address','private_place')})"
curl -s -H "$K" "http://127.0.0.1:8787/store/agestyles/store-directory" | python3 -c "
import json,sys
for s in json.load(sys.stdin)['stores']: print(s['name'],s['municipality'],s['location'],bool(s['logo']))"
