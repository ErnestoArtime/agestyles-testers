visita a "Configurar mi tienda" "Compartir mi tienda" "Cupones"
pon 0 PRIMERO; busc "Crear cup"; tel tap "Crear cupón"; sleep 2; tail -1 $T/puerta.log
R=$(q "select id from seller where handle like 'flores%'")
q "select count(*) from fulfillment_shipping_option_seller_seller where seller_id='$R'"; q "select count(*) from stock_location_stock_location_seller_seller where seller_id='$R'"
adm POST /admin/sellers/$R/approve '{}' | head -c 300
q "select status from seller where id='$R'"
tel cierra negocio; tel abre negocio; ir "Configurar mi tienda"; tel foto c; ir Notificaciones; tel foto d
adb shell cmd uimode night yes; sleep 2; ir "Cupones"; tel foto e; ir "Diseño de mi tienda"; tel foto f; adb shell cmd uimode night no
adb shell settings put system font_scale 1.3; sleep 2; ir "Equipo y permisos"; tel foto g;  tel tap "Abrir menú"; tel foto i; tel atras; adb shell settings put system font_scale 1.0
hoja h2.jpg c.jpg d.jpg e.jpg f.jpg g.jpg i.jpg
