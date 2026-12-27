D=$(dirname $(which tel))
cat > $D/ti <<'E'
#!/usr/bin/env bash
# ti "Nombre" : Tienda desde cero en la página de esa tienda
tel cierra tienda; tel abre tienda; tel espera "Abrir menú" 20; tel tap "Abrir menú" >/dev/null; tel tap Tiendas; sleep 4; busc "$1" 5; tel tap "Ver los productos de Demo · $1" >/dev/null || tel tap "$1"; sleep 5
E
chmod +x $D/ti
tel sube 2; tel tap "Información de la tienda" 1 ; sleep 2; tel foto a; tel ui | sed -n 10,45p; bb; tel foto b
tel abre negocio
tel foto n; ir "Información de la tienda"; busc "Mostrar la ubicaci"; tel tap "Mostrar la ubicación exacta" 1; busc "Sitio web"; tel ui | grep '^.F'
c=$(tel ui | grep -c '^.F'); pon $((c-1)) "no es una web"; busc "Guardar informaci"; tel tap "Guardar informaci"; sleep 2; tel foto c; tail -1 $T/puerta.log; tel ui | head -30
hoja h.jpg a.jpg b.jpg n.jpg c.jpg
