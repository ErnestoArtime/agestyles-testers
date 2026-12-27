tel abre negocio; tel tap Editar 0; sleep 1; pon 0 "Cuidado de la piel"; busc Aplicar; tel tap Aplicar; sleep 1; tel tap Eliminar 1; sleep 1; tel tap "Eliminar sección"; sleep 1; tel foto a; tel ui | sed -n 5,20p
ir "Cupones"; ir "Secciones de mi tienda"; tel foto a2; tel ui | grep -E "Piel|piel|Ofertas|guardar"
ir "Portada de mi tienda"; tel foto b; tel ui; bb; tel foto c; tel ui | tail -25
hoja h.jpg a.jpg a2.jpg b.jpg c.jpg
