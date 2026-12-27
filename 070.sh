D=$(dirname $(which tel)); cat > $D/visita <<'E'
#!/usr/bin/env bash
# visita prefijo pantalla... : abre cada pantalla y muestra acciones y errores
p=$1; shift; i=0; L=""
for s in "$@"; do i=$((i+1)); a=$(wc -l < $T/puerta.log); ir "$s" 3 >/dev/null; echo "### $s"; tel ui | grep -E '^\*[^!]|pued|rol|permis|Solo|pudo' | grep -vE 'Abrir menú|Notificaciones' | cut -c1-120; tel foto $p$i; L="$L $p$i.jpg"; tail -n +$((a+1)) $T/puerta.log | grep -E ' (4|5)[0-9][0-9] ' | cut -c1-200; done
hoja h_$p.jpg $L
E
chmod +x $D/visita
visita a "Comisiones" "Mi plan" "Perfil de la tienda" "Información de la tienda" "Entrega a domicilio" "Moneda y tasa" 
visita b "Compartir mi tienda" "Mi dirección web" "Cupones" "Diseño de mi tienda" "Portada de mi tienda" "Secciones de mi tienda" "Solicitar categoría"
