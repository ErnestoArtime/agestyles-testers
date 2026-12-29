Q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
k(){ adb shell input keyevent 4; sleep 1; }
tel tap "Usar Calle 23"; sleep 2; tel ui | grep -E "^\*F" ; tel tap "Municipio de La Habana,"; sleep 1; tel ui | head -5; tel tap "Cerrar" 1; sleep 1
c=$(tel ui | grep -cE "^\*F"); tel campo $((c-1)) "51234567"; k; tel foto f1; tel ui | grep -E "Munic|\*F"
tel tap "Continuar"; sleep 7; tel foto f2; tel ui; tel baja 1; tel foto f3; tel ui | grep -E "USD|Grat|Envío|domic|Recog"
tel sube 2; for i in 0 1; do o=$(tel ui | grep -m1 -nE "Env[ií]o a domicilio|Mensajer"); echo "$o"; done
tel tap "Ir al pago"; sleep 6; tel foto f4; tel ui; tel baja 1; tel foto f5
hoja h1.jpg f1.jpg f2.jpg f3.jpg f4.jpg f5.jpg; tel fallos
