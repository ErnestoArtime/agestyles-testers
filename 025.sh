. $T/f.sh
tel xy 540 2230; sleep 2; tel foto n3; tel ui; tel tap "Cancelar pedido" 1 ; sleep 1; tel ui | grep "^\*" | head -4; sleep 5; tel foto n4
q "select display_id,status from \"order\" where display_id=4"; q "select ii.sku,reserved_quantity,stocked_quantity from inventory_level il join inventory_item ii on ii.id=il.inventory_item_id where sku like '%CAFE%'"
hoja h.jpg n3.jpg n4.jpg
