tel baja 1; tel tap "Crear cupón"; sleep 2; tel foto a1; tel ui | grep -v "^\*" | head -12
tel campo 1 ""; adb shell input keyevent 67 67 67; tel escribe 10; bash $T/kb.sh; tel baja 3; tel tap "Crear cupón"; sleep 2; tel foto a2; tel sube 3; tel ui | sed -n 5,9p
tel ui | grep F; tel campo 3 ""; adb shell input keyevent 67 67 67 67 67 67 67 67 67 67; tel escribe 2026-12-27; bash $T/kb.sh; tel campo 4 1; bash $T/kb.sh; tel baja 3; tel tap "Crear cupón"; sleep 3; tel foto a3; tel sube 3; tel foto a4; tel ui | sed -n 5,16p
hoja a.jpg a1.jpg a2.jpg a3.jpg a4.jpg
