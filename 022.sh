cat "$T/base.mjs" - > "$T/p22.mjs" <<'J'
const s=()=>sql(`select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku like 'DEMO-MODA%' and l.deleted_at is null order by 1`);
console.log(s());
J
node "$T/p22.mjs" | grep -E "GUAYABERA-3|YAREY|BLUSA-ALGODON-2"
tel tap Cerrar; sleep 1; tel tap "Ver Pedido #22"; sleep 4; tel tap "Registrar cobro"; sleep 1; tel tap "Registrar 18"; sleep 4; tel foto a; tel ui | head -40; tel baja 3; tel foto b; tel ui | tail -20
tel tap "Iniciar preparación"; sleep 2; tel foto c; tel ui | tail -8; tel tap "Iniciar preparación" 0; tel tap "Iniciar preparación" 1; sleep 4; tel foto d; tel ui | tail -25
node "$T/p22.mjs" | grep -E "GUAYABERA-3|YAREY|BLUSA-ALGODON-2"
