. $T/f.sh
tel campo 3 "Calle 23 #1205 e/ 18 y 20"; kb; tel baja 1; tel ui | sed -n 12,40p; tel tap "Municipio de La Habana, Sin"; sleep 2; tel foto a1; tel tap "Cerro" ; sleep 2; tel ui | grep -n "F\|Cerro\|Guardar"
n=$(tel ui | grep -c "^[* ]F"); tel campo $((n-1)) "123"; kb; tel tap Continuar; sleep 3; tel foto a2; tel ui | sed -n 10,50p
hoja h.jpg a1.jpg a2.jpg
