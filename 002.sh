echo $PATH; pwd
tel tap "Abrir menú"; tel foto menu; tel ui; tel baja; tel ui >/tmp/m2; tel foto menu2; cat /tmp/m2 | cut -c1-70
tel atras; sleep 1; tel tap Más 0; sleep 2; tel foto mas; tel ui | grep '^\*'; tel baja; tel foto mas2;tel ui | grep '^\*'; tel baja;  tel foto mas3;tel ui | grep '^\*'
hoja h1.jpg menu.jpg menu2.jpg mas.jpg mas2.jpg mas3.jpg
