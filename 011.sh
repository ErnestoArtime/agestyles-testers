tel xy 500 1490; sleep 2; tel ui | grep -v "Finalizar" | head -40
tel tap "Plaza" ; sleep 1; tel campo 4 53334444; adb shell input keyevent 111; sleep 1; tel foto a; tel tap Continuar; sleep 5; tel foto b; tel ui | head -40
