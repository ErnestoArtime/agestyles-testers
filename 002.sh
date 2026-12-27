adb shell settings put global hide_error_dialogs 1; tel tap "Wait"; sleep 5
tel abre negocio; tel foto 1; tel ui | head -30
P=$(grep moda-malecon $T/cuentas.txt | grep -oE 'Demo-[A-Za-z0-9_-]{12}"' | tr -d '"')
tel campo 0 agestylesdevelop+demo-moda-malecon@gmail.com; tel campo 1 "$P"; adb shell input keyevent 66; sleep 6; tel foto 2; tel ui | head -40
