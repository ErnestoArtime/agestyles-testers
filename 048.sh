. $T/f.sh
tel tap Suspender; sleep 1; tel tap Confirmar; sleep 5; tel foto s2; tel ui | sed -n 1,24p
tel tap Reactivar || tel tap "Demo · Belleza"; sleep 2; tel tap Reactivar; sleep 1; tel foto s22; tel ui | head -10; tel tap Confirmar; sleep 5; tel ui | sed -n 1,12p
tel ui | grep -q "Eliminar tienda" || { tel tap "Demo · Belleza"; sleep 3; }
tel tap "Eliminar tienda"; sleep 2; tel foto s3; tel ui | head -14; tel tap Cancelar; sleep 1
q "select name,status from seller"
tel ui | grep -q "Editar info" || { tel tap "Demo · Belleza"; sleep 3; }
tel tap "Editar información pública"; sleep 4; tel foto s4; tel ui
hoja h.jpg s2.jpg s22.jpg s3.jpg s4.jpg
