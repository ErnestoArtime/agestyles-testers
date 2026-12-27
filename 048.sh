S=$(cat /tmp/bel)
q "update seller set metadata=jsonb_set(metadata,'{agestyles_template}','{\"structure\":\"escaparate\",\"card\":\"cuadrada\",\"header\":\"texto\",\"accent\":\"propio\",\"color\":\"#6B21A8\"}') where id='$S'"
ti Belleza; tel foto a
tel abre negocio; ir "Secciones de mi tienda"; tel foto b; tel tap "Añadir sección"; sleep 1; tel foto c; tel ui
hoja h.jpg a.jpg b.jpg c.jpg
