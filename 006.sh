. $T/f.sh
tel atras; ir t account/register; tel tap "ana@lab"; sleep 1; tel xy 995 2180; sleep 1; tel foto ime1; tel escribe "X"; sleep 1; tel ui | grep "F "
tel atras; tel tap "Al menos 8" ; sleep 1; tel foto ime2; tel escribe "Laboratorio-2026"; sleep 1; tel foto ime3; tel ui | grep "F \|Crear cuenta"
tel tap "Crear cuenta" 1; sleep 7; tel foto cuenta; tel ui | head -40
hoja a.jpg ime1.jpg ime2.jpg ime3.jpg cuenta.jpg
