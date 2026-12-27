. $T/f.sh
cd $T; cat > s9.mjs <<'E'
export default async ({ N,P,moda,sql }) => { const [i,l]=sql(`select i.id||'|'||l.location_id from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='DEMO-MODA-MALECON-BLUSA-ALGODON-5'`).split("|"); const r=await P(N+"/vendor/agestyles/inventory-movements",{inventory_item_id:i,location_id:l,type:"alta",quantity:3},moda.h); console.log("alta",r.s); };
E
node lab.mjs ./s9.mjs; cd - >/dev/null
tel sube 3; adb shell input swipe 800 700 200 700 700; sleep 2; tel foto a1; adb shell input swipe 950 700 100 720 150; sleep 2; tel foto a2
tel baja 3; tel tap "Ver ficha completa"; sleep 6; adb shell input swipe 800 700 200 700 500; sleep 2; tel foto a3; tel ui | sed -n 1,12p
tel tap "Compartir"; sleep 4; tel foto a4; tel ui | head -12; tel atras
hoja h.jpg a1.jpg a2.jpg a3.jpg a4.jpg
