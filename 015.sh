. $T/ay.sh
Q "select s.name,address_1,a.city,a.phone from seller s left join seller_address a on a.seller_id=s.id"
tel tap "Elegir imagen"; sleep 5; tel foto o1; tel ui | head -20; tel ui > u.txt
tel tap "Photo" || tel xy 180 1100; sleep 4; tel foto o2; tel ui | grep -iE "imagen|jpg|Done|Add"
tel tap "Enviar comprobante"; sleep 7; tel foto o3; tel ui
cat > $T/api.py <<'P'
P
grep -n "PORT\|localhost\|127.0.0.1" $LAB/agestyles/lab/api.sh | head -20; ls $T | head -40; sed -n 1,60p $LAB/agestyles/lab/procesos.mjs
hoja h1.jpg o1.jpg o2.jpg o3.jpg; tel fallos
