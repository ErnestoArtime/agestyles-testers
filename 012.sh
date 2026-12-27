tel cierra negocio; tel abre tienda; sleep 6; tel tap "Abrir menú"; sleep 3; tel foto a; tel atras; sleep 1; tel tap Cuenta; sleep 3; tel foto b; tel ui | grep "^\*" | tail -14
curl -s "http://127.0.0.1:8787/_lab" >/dev/null; adb shell cmd uimode night yes; sleep 3; tel foto c; adb shell cmd uimode night no
hoja h.jpg a.jpg b.jpg c.jpg; tel fallos
