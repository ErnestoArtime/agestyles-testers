. $T/f.sh
q "update seller set metadata = metadata || '{\"whatsapp_phone\":\"+5350000003\"}' where handle='demo-belleza'"
cd $T; cat > s11.mjs <<'E'
export default async ({ N,P,belleza }) => { const v=await P(N+"/vendor/agestyles/sales-mode",{sales_mode:"catalog_whatsapp",mode:"catalog_whatsapp"},belleza.h); console.log(v.s,JSON.stringify(v.d).slice(0,300)); };
E
node lab.mjs ./s11.mjs; cd - >/dev/null
tel cierra tienda; tel abre tienda; sleep 3; tel campo 0 "champu"; kb; sleep 4; tel foto i0; tel ui | grep "Pedir\|Agregar"; tel tap "Champú"; sleep 4; tel foto i1; tel tap "Pedir por" ; sleep 4; tel foto i2; tel ui | head -5; tel atras; sleep 2; tel ui | head -2
tel cierra tienda; tel abre tienda; sleep 2; tel tap Carrito; sleep 3; for i in 1 2 3 4; do P=$(tel ui | grep "Aumentar" | head -1 | grep -o '\[[0-9]*,[0-9]*' | tr -d '['); [ -n "$xy" ] || xy=$P; adb shell input tap $(( ${xy%,*}+45 )) $(( ${xy#*,}+45 )); done; sleep 1; tel foto i3; sleep 3; tel foto i4; tel ui | grep -A3 "Cantidad\|Subtotal"
hoja h.jpg i0.jpg i1.jpg i2.jpg i3.jpg i4.jpg
