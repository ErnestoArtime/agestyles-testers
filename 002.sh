n() { tel ui | grep -oE "[0-9]+ de [0-9]+"; }
d() { adb shell input swipe $1 1300 $2 1300 ${3:-220}; }
tel atras; tel tap "Vestido de lino"; sleep 5; echo "inicio $(n)"
for t in 120 220 400 700; do d 900 150 $t; sleep 2; echo "izq $t ms → $(n)"; d 150 900 $t; sleep 2; echo "der $t ms → $(n)"; done
echo "por encima, sin tocar la foto (y=1900)"; for i in 1 2 3; do adb shell input swipe 900 1900 150 1900 250; sleep 2; echo "→ $(n)"; done
echo "por debajo de la foto, luego atrás"; for i in 1 2 3; do adb shell input swipe 150 1900 900 1900 250; sleep 2; echo "→ $(n)"; done
adb shell screenrecord --time-limit 6 --size 540x1200 /sdcard/v.mp4 & sleep 1; d 900 150 220; sleep 3; d 900 150 220; wait; adb pull /sdcard/v.mp4 v.mp4 >/dev/null; echo "→ $(n)"; which ffmpeg && ffmpeg -loglevel error -i v.mp4 -vf "fps=10,scale=180:-1,tile=10x4" -frames:v 1 v.jpg; rm -f v.mp4
