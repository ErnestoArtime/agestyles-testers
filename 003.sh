. "$T/api.env"; cd "$LAB/src/apps/commerce-api"; cat > src/scripts/lab-aviso.ts <<'X'
import job from "../jobs/low-stock-alerts";
export default async ({ container }: any) => { await job(container); };
X
q() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
n() { q "select count(*), count(distinct payload->>'product'), string_agg(distinct title||' '||body,' | ') from agestyles_notification where event_code='seller_low_stock'" 2>&1 || true; }
q "select column_name from information_schema.columns where table_name='agestyles_notification'" | tr '\n' ' '; echo
n() { q "select count(*), coalesce(string_agg(distinct title||': '||body,' | '),'') from agestyles_notification where event_code='seller_low_stock' and created_at > '$H'"; }
r() { timeout 100 pnpm exec medusa exec ./src/scripts/lab-aviso.ts > /tmp/r.log 2>&1; grep -iE "skipped|told|error" /tmp/r.log | head -3; echo "$1 → $(n)"; }
H=$(q "select now()"); s() { q "update inventory_level set stocked_quantity=$2 where inventory_item_id=(select id from inventory_item where sku='DEMO-MODA-MALECON-VESTIDO-LINO-$1')" >/dev/null; }
s 1 3; s 2 3; q "update inventory_item set metadata=null" >/dev/null
r "primera pasada"; s 1 1; r "baja a 1 (por defecto calla)"; s 1 0; r "se agota S"; r "sigue agotada"; s 1 2; r "repuesta"; s 1 0; r "se agota otra vez"
m=$(q "select id from seller where handle like '%moda%'"); q "update seller set metadata=metadata||'{\"agestyles_stock_alert\":2}' where id='$m'" >/dev/null; r "la tienda elige 2: nada de golpe"; s 2 1; r "M baja a 1"
q "select metadata->>'agestyles_stock_alert', count(*) from inventory_item group by 1"
