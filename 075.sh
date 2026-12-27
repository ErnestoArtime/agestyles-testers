tel tap "Abrir menú"; tel tap "Cerrar sesi"; sleep 4; tel foto a; tel ui | sed -n 3,8p
entra.sh moda-gestor; sleep 3; tel foto b; tel ui | sed -n 1,20p; grep -E "auth/member|members/me|sellers" $T/puerta.log | tail -4 | cut -c1-250
hoja h.jpg a.jpg b.jpg
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null; tel abre negocio
tel tap Continuar; sleep 1; tel foto v1; tel campo 0 "nadie@lab.example"; tel campo 1 "malaclave1"; tel tap Continuar; sleep 4; tel foto v2; tel ui | grep -iE "corre|contras|error" 
tel tap "¿Olvidaste"; sleep 3; tel foto v3; tel ui; tel tap "Enviar"; sleep 1; tel foto v4; tel campo 0 "agestylesdevelop+demo-belleza@gmail.com"; tel tap Enviar; sleep 4; tel foto v5; tel ui; tail -4 $T/puerta.log | cut -c1-250
hoja h2.jpg v1.jpg v2.jpg v3.jpg v4.jpg v5.jpg
