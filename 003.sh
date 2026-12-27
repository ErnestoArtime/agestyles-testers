D=agestyles/lab; D=$(dirname $(which tel))
cat > $D/ir <<'E'
#!/usr/bin/env bash
# ir "Texto del menú"
tel tap "Abrir menú" >/dev/null || { tel atras; sleep 1; tel tap "Abrir menú" ; }
tel sube 2
for i in 1 2 3; do tel ui | grep -qE "^\*\+? *$1[ ,\[]" && break; tel baja; done
tel tap "$1"; sleep ${2:-4}
E
cat > $D/busc <<'E'
#!/usr/bin/env bash
# busc TEXTO : baja hasta que aparezca
for i in $(seq ${2:-8}); do tel ui | grep -qi -- "$1" && exit 0; tel baja; done; echo "NO HALLADO $1"; exit 1
E
cat > $D/q <<'E'
#!/usr/bin/env bash
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"
E
chmod +x $D/ir $D/busc $D/q
q "\dt" | grep -iE 'agesty|store|coupon|deliver|setting' | cut -d'|' -f2 | tr '\n' ' '
ir "Configurar mi tienda"; tel ui; tel foto s1; tel baja; tel foto s2; tel ui | tail -12
ir "Mi plan"; tel foto p1; tel ui; tel baja; tel foto p2; tel ui |grep -v '\[.*,1[0-9][0-9] '; tel baja;tel foto p3; tel baja; tel foto p4
hoja h1.jpg s1.jpg s2.jpg p1.jpg p2.jpg; hoja h2.jpg p3.jpg p4.jpg
