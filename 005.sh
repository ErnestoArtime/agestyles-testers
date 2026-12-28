tel tap "Abrir menú"; sleep 2; tel ui | grep "^\*" | cut -c1-70 | head -40; tel tap "Existencias y ventas"; sleep 1; tel tap "Clientes" || (tel ui | grep "^\*" | cut -c1-70); sleep 4; tel foto a; tel ui | grep "^\*" | head; tel xy 540 800; sleep 4; tel foto b
hoja h.jpg a.jpg b.jpg; tel fallos
