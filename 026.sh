adm POST /admin/agestyles/delivery/options '{"action":"apply"}'
n=$(tel ui | grep '^.F' | grep -n ',1815 ' | cut -d: -f1); pon $((n-1)) "5"
n=$(tel ui | grep -A1 'Plaza de la Rev' | tail -1); echo "$n"; k=$(tel ui | grep '^.F' | grep -nF "$n" | cut -d: -f1); pon $((k-1)) "2,5"
tel ui | grep -A1 -E "Playa|Plaza"; busc Guardar; tel tap Guardar; sleep 2; tel foto a; tail -1 $T/puerta.log
ir Resumen 2; ir "Entrega a domicilio"; bb;bb; tel foto b; tel ui | grep -A1 -E "Playa|Plaza"
tel abre tienda; tel ui | sed -n 1,6p; tel campo 0 "comprador@lab.example"; tel atras; tel campo 1 Ana; tel atras; tel campo 2 Prueba; tel atras; tel campo 3 "Calle 5ta 100"; tel atras; tel tap "Elige un municipio"; sleep 2; tel foto c; tel ui | grep -E 'Playa|Plaza'
hoja h.jpg a.jpg b.jpg c.jpg
