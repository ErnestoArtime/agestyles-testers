k(){ adb shell input keyevent 4; sleep 1; }
tel tap "Número de teléfono"; sleep 1; tel escribe "51234567"; sleep 1; k; tel foto g1; tel ui | grep -E "\*F"
tel sube 1; tel tap "Perez51234567"; adb shell input keyevent 123; tel borra 8; k; tel ui | grep -E "\*F"
tel tap "Continuar"; sleep 7; tel foto g2; tel ui
tel baja 1; tel foto g3; tel ui | grep -vE "Navigate|Paso|^  [123] "
tel ui | grep -E "^\*.*(Env|domic|Entrega|Recog)" 
hoja h1.jpg g1.jpg g2.jpg g3.jpg; tel fallos
