cat > $T/kb.sh <<'Y'
sleep 1; adb shell dumpsys input_method | grep -q "mInputShown=true" && tel atras; true
Y
tel tap "Nuevo producto"; sleep 5; tel ui | sed -n 5,20p; tel foto a1; tel tap "Recuperar" || tel tap Continuar; sleep 4; tel foto a2; tel baja 2; tel ui
hoja a.jpg a1.jpg a2.jpg
