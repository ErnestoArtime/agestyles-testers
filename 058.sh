S=$(cat /tmp/bel); tel tap "Guardar portada"; sleep 2; tail -1 $T/puerta.log
q "select key,value from seller, jsonb_each(metadata) where id='$S' and key ilike '%home%'"
b=$(q "select banner from seller where id='$S'" | sed 's#http://10.0.2.2:8787/media#https://media.lab.invalid#'); P=$(q "select id from product where title='Crema hidratante facial'"); echo $b $P
# token vendedor
pw=$(grep "demo-belleza@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
tk=$(curl -s -XPOST http://127.0.0.1:19081/auth/member/emailpass -H 'content-type: application/json' -d "{\"email\":\"agestylesdevelop+demo-belleza@gmail.com\",\"password\":\"$pw\"}" | python3 -c 'import json,sys;print(json.load(sys.stdin)["token"])')
PF=$(q "select id from product where title='Perfume floral'")
curl -s -XPOST http://127.0.0.1:8787/negocio/vendor/agestyles/store-home -H "authorization: Bearer $tk" -H "x-seller-id: $S" -H 'content-type: application/json' -d "{\"banners\":[{\"id\":\"b1\",\"title\":\"Rebajas de fin de temporada\",\"subtitle\":\"Hasta agotar\",\"image_url\":\"$b\",\"cta_label\":\"Ver oferta\",\"link\":{\"kind\":\"product\",\"value\":\"$P\"}}],\"featured_product_ids\":[\"$PF\"]}" | head -c 700
ti Belleza; sleep 2; tel foto c; tel ui | sed -n 1,20p; tel tap "Rebajas"; sleep 4; tel foto d; tel atras
tel abre negocio; ir "Portada de mi tienda"; tel foto e
hoja h.jpg c.jpg d.jpg e.jpg
