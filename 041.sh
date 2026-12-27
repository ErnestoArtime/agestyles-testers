. $T/f.sh
tel tap Guardar; sleep 3; tel sube 1; tel ui | grep -iE "guardad|revisa|precio.*municip" ; tel sube 2; tel foto e2; u | sed -n 2,4p
tel ui | grep -q "Cerro" || tel baja 1
tel baja 3; tel xy 830 1010; tel escribe "5"; tel atras; tel foto e3; tel tap Guardar; sleep 3
tel tap "Aplicar a 5"; sleep 1; tel foto e4; tel ui | head -6; tel tap "Aplicar reglas"; sleep 5; tel foto e5; tel ui | tail -8
q "select value from store_metadata" 2>/dev/null | head -2
node $T/env.mjs
grep "agestyles/delivery" $T/puerta.log | tail -6
tel sube 3; tel foto e6; u | sed -n 2,4p
hoja h.jpg e2.jpg e3.jpg e4.jpg e5.jpg e6.jpg
