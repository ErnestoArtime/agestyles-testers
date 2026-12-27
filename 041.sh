TK=$(docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select token from member_invite where email='yanet@lab.example' order by created_at desc limit 1")
echo ${#TK}; adb shell "am start -a android.intent.action.VIEW -d 'agestyles-business-lab://aceptar-equipo?token=$TK'" ; sleep 7; tel ui; tel foto a1; tel tap "Aceptar" || tel tap "Unirme"; sleep 7; tel foto a2; tel ui | head -30
hoja a.jpg a1.jpg a2.jpg
