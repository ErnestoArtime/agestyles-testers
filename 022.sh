. $T/f.sh
tel sube; tel tap "Dar admin"; sleep 1; tel foto g1; tel ui | grep "^\*"; tel atras; sleep 1; tel foto g2; tel ui | head -3
tel tap "Demo · Moda"; sleep 1; tel foto g3; tel ui | grep "^\*"
hoja a.jpg g1.jpg g2.jpg g3.jpg
entra.sh jugueteria; sleep 5; tel foto n0
for s in products inventory orders more analytics commissions product-new agent-sale store-info my-plan store-coupons movements catalog-import store-currency; do ir n $s 5; tel foto $s; done
hoja b.jpg n0.jpg products.jpg inventory.jpg orders.jpg more.jpg; hoja c.jpg analytics.jpg commissions.jpg product-new.jpg agent-sale.jpg store-info.jpg; hoja d.jpg my-plan.jpg store-coupons.jpg movements.jpg catalog-import.jpg store-currency.jpg
tel fallos
