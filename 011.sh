tel tap "Planes y avisos"; sleep 1; tel baja; tel tap Planes; sleep 2; tel ui | grep -i descart && tel tap Descartar; sleep 3; tel foto y1; tel ui | cut -c1-110 | sed -n 6,30p
tel tap "Pago de Demo"; sleep 2; tel foto y2; tel tap Aprobar; sleep 1; tel tap "Sí, aprobar"; sleep 4; tel foto y3; tel tap "Tiendas ("; sleep 1; tel foto y4; tel tap "Demo · Moda"; sleep 2; tel foto y5; tel baja 6; tel foto y6; tel ui | cut -c1-120 | tail -22
tel tap Cerrar; tel tap "Planes ("; tel tap "Plan Basico"; sleep 1; tel baja 5; tel foto y7; tel ui | tail -8
