. $T/f.sh
tel cierra tienda; tel abre tienda; tel tap "Lápices de colores (24 unidades), "; sleep 3; tel tap "Agregar"; sleep 3; tel ui | grep Carrito
red 0 503; tel cierra tienda; tel abre tienda; sleep 2; red 0 0; tel tap Reintentar; sleep 6; tel ui | grep Carrito; tel tap Carrito; sleep 3; tel foto c1; tel cierra tienda; tel abre tienda; sleep 3; tel ui | grep "arrito"; tel tap Carrito; sleep 3; tel foto c2
for i in 1 2 3 4 5; do adb shell "input tap 135 2240; input tap 675 2240; input tap 945 2240; input tap 405 2240"; done; sleep 2; tel foto t1
adb shell settings put system accelerometer_rotation 0; adb shell settings put system user_rotation 1; sleep 3; tel foto rot; adb shell settings put system user_rotation 0
adb shell "input keyevent 4; input keyevent 4; input keyevent 4; input keyevent 4; input keyevent 4"; sleep 2; adb shell dumpsys window | grep mCurrentFocus; adb shell monkey -p com.eavlabs.agestyles.buyerlab -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 5; tel foto t2
hoja a.jpg c1.jpg c2.jpg t1.jpg t2.jpg
tel cierra negocio; tel abre negocio; sleep 4; for i in 1 2 3 4; do adb shell "input tap 324 2240; input tap 540 2240; input tap 756 2240; input tap 972 2240; input tap 108 2240"; done; sleep 3; tel foto n1; tel tap Productos 1; sleep 3; tel foto n2; tel tap "Pelota de"; sleep 4; tel foto n3; tel ui | head -40
adb shell "input keyevent 4; input keyevent 4; input keyevent 4; input keyevent 4"; sleep 2;  adb shell dumpsys window | grep mCurrentFocus
hoja b.jpg n1.jpg n2.jpg n3.jpg
tel fallos | tail -8
