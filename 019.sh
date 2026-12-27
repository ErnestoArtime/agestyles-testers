busc "Sitio web"; c=$(tel ui | grep -c '^.F'); pon $((c-1)) "https://belleza.lab.example"; pon $((c-6)) "@belleza_vedado"; busc "Guardar informaci";  tel tap "Guardar informaci"; sleep 2; tail -1 $T/puerta.log
q "select metadata->'agestyles_info'->'socials', metadata->'agestyles_info'->'location_public' from seller where handle like '%belleza%'"
tel abre tienda; ti "Belleza"; tel tap "Información de la tienda" 1; bb; tel foto a; tel ui | grep -iE "infanta|plaza|llegar|insta|web|km"
tel abre negocio; ir Cupones; tel foto b; bb 2; tel foto c; tel ui
hoja h.jpg a.jpg b.jpg c.jpg
