adb logcat -c; S=$(cat /tmp/bel)
ti Belleza; adb logcat -d -s ReactNativeJS:E | cut -c1-600 | head -12
for t in catalogo:vertical vitrina:horizontal; do q "update seller set metadata=jsonb_set(metadata,'{agestyles_template}','{\"structure\":\"${t%:*}\",\"card\":\"${t#*:}\",\"header\":\"izquierda\",\"accent\":\"verde\"}') where id='$S'"; adb logcat -c; ti Belleza; tel foto ${t%:*}; echo "== $t"; tel ui | head -4; adb logcat -d -s ReactNativeJS:E | grep -m1 -i invariant | cut -c1-300; done
curl -s "http://127.0.0.1:8787/store/agestyles/store-info?seller_id=$S" -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" | grep -o '"template":{[^}]*}'
hoja h.jpg catalogo.jpg vitrina.jpg
