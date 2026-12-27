. $T/f.sh
for i in 1 2 3; do tel tap "Registrar baja de una unidad" 1; sleep 5; done; tel ui | grep -A3 "Camisa"
bash $T/corre.sh <<'J'
const p=async()=>JSON.stringify((await pide(`${L}/store/products?q=Camisa de prueba&region_id=${region}&fields=id,title`)).d).slice(0,250);console.log("antes de activar",await p());
J
tel tap Más; sleep 1; tel tap "Agotados y avisos"; sleep 5; tel ui | sed -n 5,40p; tel foto a; tel tap "Mostrar Camisa"; sleep 1; tel foto b; sleep 3; tel ui | grep -A3 "Camisa"; tel foto c; tel tap "Con aviso"; sleep 1; tel foto d; grep restock $T/puerta.log | tail -3
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
