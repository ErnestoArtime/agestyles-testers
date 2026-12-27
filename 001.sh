curl -s -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" "http://127.0.0.1:8787/store/products?limit=1&fields=title,thumbnail" | head -c 300; echo
tail -3 $T/seed.log | cut -c1-300
adb logcat -c; tel abre negocio; tel foto 1-inicio; tel ui
P=$(grep moda-malecon $T/cuentas.txt | grep -oE 'Demo-[A-Za-z0-9_-]{12}"' | tr -d '"'); echo "clave ok ${#P}"
tel campo 0 agestylesdevelop+demo-moda-malecon@gmail.com; tel campo 1 "$P"; tel foto 2-login; adb shell input keyevent 111; sleep 1; tel ui | head -30
