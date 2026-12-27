tel tap Confirmar; sleep 4; tel foto a1
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select name,status from seller where name like 'Calz%'"
cat > $T/yo.sh <<'Y'
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio; tel campo 0 "$1"; tel campo 1 "$2"; tel tap Continuar; sleep 8
Y
bash $T/yo.sh yanet@lab.example cortaClave-2026; tel tap Notificaciones; sleep 3; tel foto a2; tel atras; tel tap Más; sleep 3; tel ui; tel foto a3
tel tap "Configurar mi tienda"; sleep 5; tel ui; tel foto a4
ls $T/fotos $T/media | head -20
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
