. $T/f.sh
q "select metadata from seller where handle='demo-belleza'"
KEY=pk_1ab0000000000000000000000000000000000000000000000000000000000001; R=$(q "select id from region limit 1")
grep "catalog" $T/puerta.log | tail -2 | cut -c1-300
cd $T; cat > s12.mjs <<'E'
export default async ({ L,pide,region,sql,A,N,P,moda,of,om }) => { for (const p of ["/store/agestyles/catalog","/store/agestyles/storefront/catalog"]) { const r=await pide(L+p+"?region_id="+region+"&q=champu"); console.log(p,r.s,JSON.stringify(r.d).slice(0,500)); } };
E
node lab.mjs ./s12.mjs; grep -n "champu" $T/puerta.log | tail -2 | cut -c1-250
adb shell cmd uimode night no
tel tap Pedidos; sleep 1; tel foto p1; tel atras; tel atras
