tel ui | grep '^.F' | head -3
pon 1 10; pon 2 10; bb; f=$(tel ui | grep '^.F' | grep -n "2026-12-31" | cut -d: -f1); pon $((f-1)) "2026-12-27"; tel ui | grep '^.F'; pon $f 1;  tel tap "Crear cupón"; tel foto z; sleep 2; tail -1 $T/puerta.log
ir Cupones; tel foto a; tel ui | sed -n 5,14p
q "select code,status,campaign_id from promotion order by created_at desc limit 3" ; q "select * from promotion_campaign order by created_at desc limit 2"
hoja h.jpg z.jpg a.jpg
