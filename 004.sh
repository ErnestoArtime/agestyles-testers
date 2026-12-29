tel tap "Iniciar sesión"; sleep 2; tel campo 0 yane@lab.example; tel campo 1 Laboratorio-2026; adb shell input keyevent 66; sleep 5; tel ui | head -12
tel tap Catálogo 1; sleep 3; tel campo 0 "vestido"; adb shell input keyevent 66; sleep 4; tel foto a; tel ui | sed -n 5,30p
tel tap "Vestido" 0; sleep 4; tel foto b; tel ui | head -50; tel baja; tel foto c; tel ui | tail -30
hoja s.jpg a.jpg b.jpg c.jpg
