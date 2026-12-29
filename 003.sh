A=http://127.0.0.1:19081
tk=$(curl -s $A/auth/user/emailpass -H 'content-type: application/json' -d '{"email":"admin@lab.example","password":"Laboratorio-2026"}' | python3 -c 'import json,sys;print(json.load(sys.stdin)["token"])')
curl -s -o /dev/null -w "%{http_code}\n" $A/admin/product-attributes -H "authorization: Bearer $tk" -H 'content-type: application/json' -d '{"name":"Ropa","handle":"talla-ropa-1","type":"multi_select","is_variant_axis":true,"is_filterable":true,"metadata":{"agestyles_codifier":"size","size_type":"ropa"},"values":[{"name":"S","rank":0},{"name":"M","rank":1},{"name":"L","rank":2},{"name":"XL","rank":3}]}'
grep -rn "CODIFIER_KEY =" $LAB/src/apps/business-app/lib/codifiers.ts
python3 - <<'P'
from PIL import Image,ImageDraw
for n,c in (("roja","#b03030"),("azul","#3050b0"),("verde","#308050")):
    i=Image.new("RGB",(900,1100),"#eee");d=ImageDraw.Draw(i);d.polygon([(250,250),(650,250),(800,400),(700,480),(650,430),(650,900),(250,900),(250,430),(200,480),(100,400)],fill=c);i.save(f"/tmp/{n}.jpg")
P
for n in roja azul verde; do adb push /tmp/$n.jpg /sdcard/Pictures/$n.jpg >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/$n.jpg >/dev/null; sleep 1; done
tel sube 5; tel atras; sleep 2; tel tap Productos; tel tap "Nuevo producto"; sleep 4
tel tap "la foto de portada"; sleep 4; tel foto selector; tel ui
