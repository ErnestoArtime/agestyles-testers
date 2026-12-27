tel tap Aplicar; sleep 1; tel foto e; 
tel tap "Subir imagen"; sleep 4; tel xy 530 1580; sleep 5; tel ui | head -5; tel tap CROP; sleep 6
tel ui | grep '^.F'; tel campo 0 "Rebajas de fin de ano"; tel atras; sleep 1; tel foto a; tel tap Producto; sleep 2; tel ui | tail -20; tel foto b
hoja h.jpg e.jpg a.jpg b.jpg
