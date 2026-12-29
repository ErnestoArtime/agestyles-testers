sed -e 's/tel tap Continuar; sleep 7/tel tap "Mantener mi sesión"; tel tap Continuar; sleep 7/' "$LAB/agestyles/lab/entra.sh" > "$T/entra2.sh"; bash "$T/entra2.sh" moda-malecon
tel tap Notificaciones; sleep 3; tel foto b; tel ui | sed -n 5,14p; tel tap "Comprobante"; sleep 5; tel foto c; tel ui; tel baja; tel foto d; tel ui | tail -40
hoja s.jpg b.jpg c.jpg d.jpg
