. $T/h.sh
prods; tel baja 3; tel tap "Pulover dos"; sleep 5; tel foto l0; tel tap "Editar producto" 1; sleep 3; tel baja 2; tel tap "Editar variante M"; sleep 1; tel baja 1; tel ui | grep 'F '
I=$(tel ui | grep 'F ' | grep -nE 'F M \[' | cut -d: -f1); tel campo $((I-1)) "XL"; adb shell input keyevent 123; teclado; tel ui | grep 'F '; tel foto l1
