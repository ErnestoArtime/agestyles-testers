. $T/f.sh
tel baja 4; tel tap "Volver a precios fijos"; sleep 1; tel foto f1; tel tap "Volver al precio fijo"; sleep 4; node $T/env.mjs; tel sube 2; tel sube 2; u | sed -n 2,3p
tel tap "Por distancia"; sleep 1; tel baja 1; tel foto f2; tel ui | tail -20; tel sube 1; tel tap "Precio fijo"; sleep 1; tel tap Guardar; sleep 3; tel foto f3; u | sed -n 2,8p
sec Moneda mo > /dev/null; tel tap "Las tiendas pueden fijar su tasa" 1; tel xy 937 925; tel tap Guardar; sleep 3; tel foto mo1; u; tel xy 937 1010; tel tap Guardar; sleep 3; u | grep fijar
sec Mantenimiento ma >/dev/null; tel tap "Activar mantenimiento"; sleep 4; tel foto ma1; u | head -9; tel tap "Desactivar mantenimiento"; sleep 4; u | head -7; grep maintenance $T/puerta.log | grep POST | tail -3
hoja h.jpg f1.jpg f2.jpg f3.jpg mo1.jpg ma1.jpg
