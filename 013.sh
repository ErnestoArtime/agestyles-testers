. $T/f.sh
entra.sh jugueteria; sleep 5; tel foto n0; tel ui | head -60
sleep 1
for s in products inventory orders more team pos analytics catalog-import; do ir n $s 5; tel foto $s; echo "== $s"; chicos; done
for s in category-requests commissions purchases store-restock movements product-new store-home store-info; do ir n $s 5; tel foto $s; echo "== $s"; chicos; done
hoja a.jpg n0.jpg products.jpg inventory.jpg orders.jpg more.jpg; hoja b.jpg team.jpg pos.jpg analytics.jpg catalog-import.jpg category-requests.jpg; hoja c.jpg commissions.jpg purchases.jpg store-restock.jpg movements.jpg product-new.jpg; hoja d.jpg store-home.jpg store-info.jpg
tel fallos
