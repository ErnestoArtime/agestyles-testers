c() { grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4; }
llena() { tel campo 0 "$1"; tel campo 1 "$2"; tel campo 2 "$3"; tel campo 3 "$4"; tel foto "$5"; tel atras; tel tap "Entrar al equipo"; sleep 9; }
llena Nadia Nueva otra@lab.example Laboratorio-2026 k0; tel foto k1; $T/u.sh 9
tail -4 $T/puerta.log | cut -c1-260
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
adb shell "am start -a android.intent.action.VIEW -d 'agestyles-business-lab://aceptar-equipo?token=$(cat $T/tk2)'" >/dev/null; sleep 12
llena Nadia Nueva nuevo2@lab.example Laboratorio-2026 k2; tel foto k3; $T/u.sh 22
adb shell pm clear com.eavlabs.agestyles.businesslab >/dev/null
adb shell "am start -a android.intent.action.VIEW -d 'agestyles-business-lab://aceptar-equipo?token=$(cat $T/tk1)'" >/dev/null; sleep 12
llena Pedro Bodega agestylesdevelop+demo-bodega@gmail.com $(c bodega) k4; tel foto k5; $T/u.sh 22
hoja h.jpg k1.jpg k3.jpg k5.jpg
