ir "Solicitar categoría"; tel foto a; tel campo 0 "Artesania"; tel atras; tel ui | sed -n 5,30p; busc "Enviar solicitud"; tel tap "Enviar solicitud"; tel foto b; sleep 2; tail -2 $T/puerta.log; tel ui | sed -n 5,40p
ir "Importar catálogo"; tel foto c; tel ui | sed -n 5,40p; 
hoja h.jpg a.jpg b.jpg c.jpg
