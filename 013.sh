tel xy 400 1200; sleep 4; tel ui | grep -A6 -E 'Quitar el punto|Punto col|Direcci|punto est|Usar est'
tel tap "Publicar el horario" 2 || tel xy 938 2125; busc "Copiar el horario"; tel ui; tel foto a
tel campo 0 "9999" ; tel atras; tel foto b; tel ui | grep -E 'F |vería'
hoja h.jpg a.jpg b.jpg
