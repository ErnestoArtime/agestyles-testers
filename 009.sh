q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
cd $LAB; { sed -n '1,/^const moda = /p' agestyles/lab/procesos.mjs; cat <<'J'
const G=A+"/admin/agestyles/plans"; let r;
r=await P(G,{action:"save_plan",plan:{name:"Basico",description:"Para empezar",price_usd:"5",modules:["delivery"],limits:{products:"10",images_per_product:"",members:""},archived:false}},admin); console.log("crear",r.s,JSON.stringify(r.d.plans??r.d).slice(0,300));
const plan=r.d.plans?.find(p=>p.name==="Basico"); 
console.log("asignar",(await P(G,{action:"assign",seller_id:moda.id,plan_id:plan.id,add:[],remove:[],limits:{},ends_at:"2027-01-03",note:"Pago 5 USD en mano"},admin)).s);
console.log("asignar vencida",(await P(G,{action:"assign",seller_id:bodega.id,plan_id:plan.id,add:[],remove:[],limits:{},ends_at:"2026-12-20",note:""},admin)).s);
console.log("pago informado",JSON.stringify(await P(N+"/vendor/agestyles/plan/payments",{plan_id:plan.id,period:"monthly",currency:"usd",reference:"PLAN-77"},moda.h)).slice(0,250));
console.log("tienda ve plan",JSON.stringify((await pide(N+"/vendor/agestyles/plan",{h:moda.h})).d.payments));
for (const b of [{action:"delete_plan",plan_id:plan.id},{action:"register_payment",seller_id:moda.id}]) {r=await P(G,b,admin); console.log(b.action,r.s,r.d.message);}
// maestros
const cats=(await pide(A+"/admin/agestyles/codifiers/categories",{h:admin})).d.categories; 
console.log("dup cat",(await P(A+"/admin/product-categories",{name:"Moda",handle:"moda-x1",is_active:true,is_internal:false,parent_category_id:null,metadata:{}},admin)).s);
J
} > agestyles/lab/e.mjs; node agestyles/lab/e.mjs; cd - >/dev/null
men(){ tel tap "Abrir menú"; sleep 1; tel tap "$1" 2>/dev/null | grep -q "NO ENC" && { tel tap "$2"; sleep 1; tel tap "$1" ; }; sleep 3; }
men "Resumen" x; tel foto x1
tel tap "Notificaciones"; sleep 3; tel foto n1; tel ui | cut -c1-140 | head -40
men "Direcciones web" "Planes y avisos"; tel foto n2; tel ui | tail -12
men "Solicitudes de categoría" "Por revisar"; tel foto n3; tel tap Decidir; tel foto n4
men "Productos en revisión" "Por revisar"; tel foto n5
men "Opiniones" "Por revisar"; tel foto n6
men "Portada de la Tienda" "Catálogo y Tienda"; tel foto n7
men "Entregas" "Catálogo y Tienda"; tel foto n8; tel tap "Por municipio"; sleep 1; tel baja; tel foto n9
