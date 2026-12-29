. $T/h.sh
tel tap "Configurar tienda"; sleep 1; tel baja 1; tel ui | grep '^\*' ; tel tap "Moneda y tasa"; sleep 4; tel baja 2; tel foto s1; tel ui | grep '^\*'; tel tap "fijos"; sleep 4; tel foto s2; tel ui | head -30
F=$(tel ui | grep 'F ' ); echo "$F"
