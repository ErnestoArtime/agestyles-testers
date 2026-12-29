irA(){ tel tap "Abrir menú" ; sleep 1; tel tap "$1" ${2:-0} || { tel baja; tel tap "$1"; }; sleep 3; }
q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Sí, verificar"; sleep 5; tel foto v2; tel ui | sed -n 5,22p
irA Tiendas; tel foto s0; tel tap "Ropa Falsa"; sleep 3; tel foto s1; tel ui | head -24
tel tap "Cerrar definitivamente" 0; sleep 1; tel foto s2; tel campo 0 "No vendemos falsificaciones"; tel atras; tel tap Confirmar; sleep 5; tel foto s3; tel ui | sed -n 5,24p
q "select name,status,status_reason from seller"
tel tap "Calzado Yusimi"; sleep 3; tel tap Aprobar; sleep 1; tel foto s4; tel tap Confirmar; sleep 5; tel foto s5
q "select event_code,count(*) from agestyles_notification group by 1 order by 1"
cd $LAB; cat > /tmp/x.mjs <<'J'
const m=sql("select public_email from agestyles_store_application where name like 'Ropa%'");
const {d}=await P(api+"/auth/customer/emailpass",{email:m,password:"Laboratorio-2026"}); const h={authorization:`Bearer ${d.token}`};
console.log("solicitante ve",JSON.stringify((await pide(L+"/store/agestyles/store-application",{h})).d));
const b={name:"Ropa Buena",description:"Otra tienda distinta y correcta",public_email:m};
console.log("reintenta",JSON.stringify(await P(L+"/store/agestyles/store-application",b,h)));
console.log("avisos",JSON.stringify((await pide(L+"/store/agestyles/notifications",{h})).d).slice(0,300));
J
{ sed -n '1,/^const admin = /p' agestyles/lab/procesos.mjs; cat /tmp/x.mjs; } > agestyles/lab/e.mjs; node agestyles/lab/e.mjs
