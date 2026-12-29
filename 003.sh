adb shell input swipe 900 1300 150 1300 350; sleep .4; tel foto a; sleep 3; tel foto b; tel ui | sed -n 1,14p
adb shell input swipe 900 1300 150 1300 350; sleep 3; tel foto c; tel ui | sed -n 1,10p
adb shell input swipe 150 1300 900 1300 350; sleep 3; tel ui | sed -n 1,8p; tel foto d
echo --- borde; adb shell input swipe 150 1300 900 1300 350; sleep 3; adb shell input swipe 150 1300 900 1300 350; sleep 3; tel ui | sed -n 1,8p
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
tel baja 2; tel foto e; tel ui | tail -40; tel baja 2; tel foto f; tel ui | tail -45; hoja g.jpg e.jpg f.jpg
