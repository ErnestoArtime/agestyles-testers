. $T/f.sh
tel tap Moda; sleep 2; tel tap M; sleep 2; tel campo 0 "20"; kb; sleep 2; tel foto g0; tel tap "Ver " ; sleep 1; tel ui | grep -i "producto" | tail -3; tel xy 600 2220; sleep 4; tel foto g1; tel ui | head -40
tel tap "Ordenar por"; sleep 2; tel foto g2; tel ui | grep "^\*" | tail -8; tel tap "Precio: menor"; tel tap "Menor precio"; sleep 4; tel foto g3; tel ui | sed -n 20,50p
hoja h.jpg g0.jpg g1.jpg g2.jpg g3.jpg
