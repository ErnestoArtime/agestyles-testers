#!/usr/bin/env bash
# API real de AgeStyles con base propia y datos ficticios, en esta máquina desechable.
set -euo pipefail
[ "${RUNNER_ENVIRONMENT:-}" = github-hosted ]
T=$RUNNER_TEMP; P=$(openssl rand -hex 24); mkdir -p "$T/media" "$T/fotos"
cat > "$T/api.env" <<E
export DATABASE_URL=postgres://agestyles_lab:$P@127.0.0.1:15472/agestyles_mercur_lab REDIS_URL=redis://127.0.0.1:16392
export JWT_SECRET=$(openssl rand -hex 32) COOKIE_SECRET=$(openssl rand -hex 32) MEDUSA_DISABLE_TELEMETRY=true
export AGESTYLES_MEDIA_DIR=$T/media AGESTYLES_MEDIA_URL=https://media.lab.invalid AGESTYLES_BUSINESS_WEB_URL=https://negocio.lab.invalid AGESTYLES_STORE_WEB_URL=https://tienda.lab.invalid AGESTYLES_NOTIFICATIONS_QUIET_HOURS=off AGESTYLES_EXPO_API_URL=http://127.0.0.1:19290/--/api/v2
export AGESTYLES_DEMO_CONFIRM=yes AGESTYLES_DEMO_PHOTOS_DIR=$T/fotos
E
. "$T/api.env"
docker run -d --name pg -p 127.0.0.1:15472:5432 -e POSTGRES_USER=agestyles_lab -e POSTGRES_PASSWORD="$P" -e POSTGRES_DB=agestyles_mercur_lab postgres:17-alpine >/dev/null
docker run -d --name rd -p 127.0.0.1:16392:6379 redis:7-alpine >/dev/null
# Fotos de las tiendas de demostración: públicas en Tienda.
e=$(curl -fsS https://tienda.eav-labs.com/ | grep -oE '/_expo/static/js/web/entry-[a-f0-9]+\.js' | sed -n 1p)
k=$(curl -fsS --compressed "https://tienda.eav-labs.com$e" | grep -oE 'pk_[a-z0-9]{28,}' | sort -u | sed -n 1p)
curl -fsS -H "x-publishable-api-key: $k" "https://agestyles-api.eav-labs.com/store/products?limit=100&fields=external_id,thumbnail" > "$T/p.json"
python3 - "$T" <<'PY'
import json,sys,urllib.request
T=sys.argv[1]; n=0
for p in json.load(open(T+"/p.json"))["products"]:
    k=p.get("external_id") or ""
    if k.startswith("agestyles-demo-") and p.get("thumbnail"):
        try:
            q=urllib.request.Request(p["thumbnail"],headers={"User-Agent":"curl/8"}); open(f"{T}/fotos/{k[15:]}.{p['thumbnail'].rsplit('.',1)[-1]}","wb").write(urllib.request.urlopen(q,timeout=30).read()); n+=1
        except Exception as e: print("foto",k,e)
print("fotos",n)
PY
cp agestyles/lab/cuba.ts src/apps/commerce-api/src/scripts/lab-cuba.ts
cd src/apps/commerce-api
for f in /tmp/demo; do :; done
until docker exec pg pg_isready -h 127.0.0.1 -U agestyles_lab >/dev/null; do sleep 1; done
pnpm build > "$T/build.log" 2>&1 || { tail -40 "$T/build.log"; exit 1; }
pnpm migrate > "$T/migrate.log" 2>&1 || { tail -40 "$T/migrate.log"; exit 1; }
pnpm exec medusa exec ./src/scripts/lab-cuba.ts 2>&1 | tail -15
docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -c "update api_key set token='pk_1ab0000000000000000000000000000000000000000000000000000000000001' where title='Lab'"
AGESTYLES_DEMO_ACTION=seed pnpm exec medusa exec ./src/scripts/demo-stores.ts > "$T/seed.log" 2>&1 || true
grep DEMO_CREDENTIAL "$T/seed.log" > "$T/cuentas.txt" || true; grep -v DEMO_CREDENTIAL "$T/seed.log" | tail -8
AGESTYLES_DEMO_ACTION=publish pnpm exec medusa exec ./src/scripts/demo-stores.ts 2>&1 | tail -8 || true
pnpm exec medusa user -e admin@lab.example -p Laboratorio-2026 2>&1 | tail -3
nohup pnpm start > "$T/api.log" 2>&1 &
cd ../../..
s=src/tools/scripts
GATEWAY_PREFIX="" GATEWAY_PORT=19186 UPSTREAM_PORT=19081 nohup node $s/buyer-lab-gateway.mjs > "$T/g1.log" 2>&1 &
GATEWAY_PREFIX=/negocio GATEWAY_PORT=19187 UPSTREAM_PORT=19081 nohup node $s/seller-lab-gateway.mjs > "$T/g2.log" 2>&1 &
GATEWAY_PREFIX=/admin-app GATEWAY_PORT=19188 UPSTREAM_PORT=19081 nohup node $s/admin-gateway.mjs > "$T/g3.log" 2>&1 &
MEDIA_DIR=$T/media nohup node agestyles/lab/puerta.mjs > "$T/puerta.log" 2>&1 &
for i in $(seq 90); do curl -fs http://127.0.0.1:19081/health && break; sleep 2; done
nohup node agestyles/lab/ruta.mjs > "$T/ruta.log" 2>&1 &
sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
for p in moda:vestido-lino bodega:cafe-molido jugu:mochila; do m=$(ls "$T/media" | grep -m1 "${p#*:}"); sql "update seller set logo='https://media.lab.invalid/$m' where handle like '%${p%:*}%'"; done
sql "update seller set metadata=coalesce(metadata,'{}'::jsonb)||'{\"whatsapp_phone\":\"+5350000002\"}' where handle like '%moda%'"
curl -s -H "x-publishable-api-key: pk_1ab0000000000000000000000000000000000000000000000000000000000001" "http://127.0.0.1:8787/store/products?limit=2&fields=title,thumbnail" | head -c 500; echo
