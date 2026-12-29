. $T/ay.sh
Q "select name,address_1,city,phone,metadata from seller s left join seller_address a on a.seller_id=s.id limit 6" | cut -c1-400
tel tap "Pedido #3"; sleep 5; tel foto m1; tel ui; tel baja 1; tel foto m2; tel ui; tel baja 1; tel foto m3; tel ui | tail -20
python3 - <<'P'
from PIL import Image,ImageDraw
i=Image.new("RGB",(800,1400),"white"); ImageDraw.Draw(i).text((60,100),"Transfermovil 15.00 OK",fill="black"); i.save("comp.jpg")
P
adb push comp.jpg /sdcard/Pictures/comp.jpg >/dev/null; adb shell am broadcast -a android.intent.action.MEDIA_SCANNER_SCAN_FILE -d file:///sdcard/Pictures/comp.jpg >/dev/null
hoja h1.jpg m1.jpg m2.jpg m3.jpg; tel fallos
