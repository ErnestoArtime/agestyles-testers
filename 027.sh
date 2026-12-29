tel campo 1 "Cliente Rosa 52223333 talla S"; adb shell input keyevent 111; tel tap "Confirmar pedido cobrado"; sleep 2; tel foto a; tel ui | tail -8; tel tap "Sí, registrar"; sleep 5; tel foto b; tel ui | head -14
tel tap Volver 0; sleep 4; tel sube 5; tel foto c; tel ui | sed -n 5,24p; tel tap "Guayabera" 0; sleep 2; tel ui | head -5
node "$T/p22.mjs" | grep GUAYABERA-1
hoja s.jpg a.jpg b.jpg c.jpg
