tel campo 3 ""; tel borra 3; tel escribe 1; tel atras; tel tap "Guardar cambios"; sleep 7; tel foto a; tel ui | sed -n 1,50p; tel baja 2; tel foto b; tel ui | tail -22; tel atras; sleep 2; tel ui | sed -n 5,30p
bash $T/corre.sh <<'J'
const email="ana.lab@lab.example",password="Laboratorio-2026";
const reg=await P(api+"/auth/customer/emailpass/register",{email,password});
console.log((await P(L+"/store/customers",{email,first_name:"Ana",last_name:"Compradora"},{authorization:`Bearer ${reg.d.token}`})).s);
const p=await pide(`${L}/store/products?q=Camisa de prueba&region_id=${region}&fields=id,title,handle,thumbnail,variants.title`);console.log(JSON.stringify(p.d).slice(0,900));
J
hoja h.jpg a.jpg b.jpg
