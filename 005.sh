irA(){ tel tap "Abrir menú" ; sleep 1; tel tap "$1" ${2:-0} || { tel baja; tel tap "$1"; }; sleep 3; }
q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
cd $LAB; sed -n '1,/^const admin = /p' agestyles/lab/procesos.mjs > agestyles/lab/e.mjs
cat >> agestyles/lab/e.mjs <<'J'
for (const t of ["1","#1","maria","maria-elena","Ana","51234567","Prueba","Moda","TRF-1001-1","Plaza"]) console.log("busca",t,"->",(await pide(A+"/admin/orders?limit=20&fields=id,display_id&q="+encodeURIComponent(t),{h:admin})).d.orders?.map(o=>o.display_id).join(","));
for (const [m,p,b] of [["POST","/admin/orders/x/cancel",{}],["POST","/admin/sellers",{name:"x"}],["GET","/admin/products"],["GET","/admin/promotions"],["GET","/admin/customers"]]) console.log(m,p,(await pide(A+p,{method:m,body:b,h:admin})).s);
console.log(JSON.stringify((await pide(A+"/admin/agestyles/overview?days=30",{h:admin})).d));
J
node agestyles/lab/e.mjs; cd - >/dev/null
irA Pedidos; tel baja 1; tel tap "Ver Pedido #4"; sleep 3; tel foto d1; tel ui | cut -c1-110; tel baja 2; tel foto d2; tel baja 2; tel foto d3; tel ui | cut -c1-120
tel tap Cerrar; sleep 1; tel sube 5; sleep 3; tel foto v0; tel tap Verificar 0; sleep 2; tel foto v1; tel ui | tail -12
