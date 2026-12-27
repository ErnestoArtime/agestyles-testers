sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
cat > $T/ruta.mjs <<'X'
import http from "node:http";
const API="https://agestyles-api.eav-labs.com/store/agestyles/delivery-location";
http.createServer(async (q,r)=>{const u=new URL(q.url,"http://x");const p=u.searchParams;const rev=u.pathname.endsWith("reverse");
 const body=rev?{point:{lat:+p.get("lat"),lng:+p.get("lon")}}:{query:p.get("q"),...(p.get("area")?{area:p.get("area")}:{})};
 const a=await fetch(API,{method:"POST",headers:{"content-type":"application/json"},body:JSON.stringify(body)}).then(x=>x.json()).catch(()=>({places:[]}));
 const rows=(a.places??[]).map(x=>({...x,lon:x.lng}));r.setHeader("content-type","application/json");r.end(JSON.stringify(rev?{place:rows[0]??null}:{places:rows}));}).listen(3108,"127.0.0.1");
X
nohup node $T/ruta.mjs > $T/ruta.log 2>&1 & sleep 1
curl -s -XPOST -H 'content-type: application/json' -d '{"point":{"lat":23.144444,"lng":-82.386549}}' http://127.0.0.1:8787/store/agestyles/delivery-location; echo
m=$(ls $T/media | grep -m1 vestido-lino); b=$(ls $T/media | grep -m1 cafe-molido); j=$(ls $T/media | grep -m1 mochila)
sql "update seller set logo='https://media.lab.invalid/$m' where handle like '%moda%'; update seller set logo='https://media.lab.invalid/$b' where handle like '%bodega%'; update seller set logo='https://media.lab.invalid/$j' where handle like '%jugu%'"
adb logcat -c; bash $T/entra.sh moda-malecon; tel tap "Más"; sleep 2; tel foto 1
tel tap "Información"; sleep 5; tel ui | head -12; tel foto 2; tel baja 1; tel foto 3; tel ui
