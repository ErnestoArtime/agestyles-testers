tel campo 0 "Ofertas"; tel atras; tel tap "Champú de coco"; tel tap "Perfume floral"; busc "Aplicar"; tel tap Aplicar; sleep 1; tel foto a; tel ui | sed -n 5,30p
busc "Añadir secci"; tel tap "Añadir secci"; sleep 1; n=$(tel ui | grep '^.F' | grep -n Ofertas | cut -d: -f1); echo n=$n; tel campo $((${n:-1}-1)) "Piel"; tel atras; busc "Crema hidra"; tel tap "Crema hidra"; busc Aplicar; tel tap Aplicar; sleep 1
adb shell input swipe 45 700 45 1500 300; tel ui | sed -n 5,40p; tel foto b
hoja h.jpg a.jpg b.jpg
