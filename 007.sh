sq(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel cierra negocio; tel abre negocio; tel tap Productos; sleep 3; tel tap "Nuevo producto"; sleep 4; tel foto c0; tel ui | head -22
tel tap "Recuperar borrador"; sleep 2; tel foto c1; tel ui | grep -E 'F |/6|Portada'
tel campo 0 "Camiseta roja prueba"; adb shell input keyevent 4; sleep 1; tel foto c2
tel tap "Elegir categor"; sleep 2; tel baja 1; tel foto c3; tel ui
