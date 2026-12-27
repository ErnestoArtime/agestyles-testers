tel tap CROP; sleep 6; tel foto b; tel ui | grep -E 'logo|portada|Quitar|perfil|error|pudo'
tel tap "Subir portada"; sleep 4; tel xy 530 1580; sleep 4; tel foto c; tel tap CROP; sleep 6; tel foto d
tel baja; tel tap "Guardar perfil"; sleep 3; tel foto e; tel ui | head -14; q "select logo,banner,description from seller where handle like '%belleza%'"
tail -6 $T/puerta.log
ir "Perfil de la tienda"; tel foto f
hoja h.jpg a.jpg b.jpg c.jpg d.jpg; hoja h2.jpg e.jpg f.jpg
