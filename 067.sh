tok=$(q "select token from member_invite limit 1")
echo "deep link admin screen"; adb shell "am start -a android.intent.action.VIEW -d 'agestyles-business-lab://aceptar-invitacion?token=$tok'" | tail -1; sleep 5; tel foto a; tel ui | head -30
