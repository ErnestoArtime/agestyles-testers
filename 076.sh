entra.sh belleza; tel tap "Abrir menú"; tel tap "Cerrar sesi"; sleep 8; tel foto a; tel ui | sed -n 2,14p; tel tap Más 0; sleep 2; tel foto b; tel ui | grep '^\*'; tel tap "Abrir menú"; tel foto b2; tel atras; tel cierra negocio; tel abre negocio; tel foto c
entra.sh belleza; tel tap Más; sleep 1; bb; tel tap "Cuenta,"; bb; tel tap "Cerrar sesión"; sleep 6; tel foto d
entra.sh moda-gestor; tel atras; sleep 1; tel foto e; tel ui | tail -5
hoja h.jpg a.jpg b.jpg b2.jpg c.jpg d.jpg e.jpg
