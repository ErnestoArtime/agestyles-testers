tel campo 0 Marta; tel campo 1 "Prueba"; tel campo 2 "marta@lab.example"; tel campo 3 "abc"; tel foto reg1; tel atras; tel tap "Crear cuenta" 1; tel tap "Crear cuenta" 2; sleep 1; tel foto reg2
tel ui | head -30
tel campo 3 "defgh123"; tel atras; tel ui | grep -i "crear cuenta"
tel tap "Crear cuenta" 1; sleep 5; tel foto reg3; tel ui
hoja h.jpg reg1.jpg reg2.jpg reg3.jpg
