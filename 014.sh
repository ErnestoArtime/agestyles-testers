. $T/ay.sh
tel tap "Pagar en CUP"; sleep 4; tel ui | grep -iE "CUP|tasa"; tel foto n1
tel tap "Informar del pago"; sleep 2; tel foto n2; tel ui | grep -vE "Naviga|Catál|Carri|Favor"; 
tel tap "Enviar comprobante"; sleep 2; tel foto n3; tel ui | grep -iE "escribe|adjunt|elige|refer"
tel tap "Elegir imagen"; sleep 4; tel foto n4; tel ui | head -20
tel ui | grep -m1 -iE "photo|foto taken|taken" ; tel tap "Photo taken" || tel xy 180 1100; sleep 3; tel foto n5; tel ui | grep -iE "imagen|jpg|quitar"
tel ui | grep -E "\*F"; tel tap "Referencia del pago" 1; tel escribe "KW12345"; k; tel ui | grep -E "\*F"; tel tap "Enviar comprobante"; sleep 6; tel foto n6; tel ui
hoja h1.jpg n1.jpg n2.jpg n3.jpg n4.jpg n5.jpg n6.jpg; tel fallos
Q "select column_name from information_schema.columns where table_name='seller_address'" | tr '\n' ' '
