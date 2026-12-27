sed -i 's/store-info?seller=/store-info?seller_id=/' $T/pub.sh
for i in $(seq 8); do l=$(tel ui | grep "^\*.*Mostrar la ubicación"); [ -n "$l" ] && break; adb shell input swipe 60 1500 60 900 400; sleep 1; done
sleep 1; l=$(tel ui | grep "^\*.*Mostrar la ubicación"); set -- $(echo "$l" | grep -oE '\[[0-9]+,[0-9]+' | tr -d '[' | tr ',' ' '); tel xy $(($1+60)) $(($2+35)); sleep 1; tel foto 1
for i in $(seq 14); do tel ui | grep -q "Guardar información" && break; adb shell input swipe 60 1700 60 700 300; sleep 1; done; tel tap "Guardar información"; sleep 5
bash $T/pub.sh
tel cierra negocio; tel abre negocio; sleep 3; tel tap "Más"; tel tap "Configurar tienda"; tel tap "Información de la tienda"; sleep 5
for i in $(seq 6); do tel ui | grep -q "F Calle" && break; tel baja; done; tel ui | grep "F Calle"
echo "--- precio por distancia sigue teniendo el punto"; curl -s http://127.0.0.1:19081/health; grep -c "ERROR" $T/puerta.log
