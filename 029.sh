. $T/f.sh
tel abre negocio; tel tap "Marcar como despachado"; sleep 6; tel ui | grep "^\*"; tel tap "entregado"; sleep 5; tel foto n1; tel ui | grep "^\*" 
tel abre tienda; sleep 2; tel ui | grep "leer" | head -2| cut -c1-150; tel tap "Pedido listo"; sleep 6; tel baja 1; tel foto a1;
cd $T; cat > s8.mjs <<'E'
export default async ({ L,N,A,pide,P,moda,admin,sql,compra,entraComprador,of,om,bodega,ob }) => { const m=await entraComprador("marta"); const c=await compra(m,[[of(om,"GUAYABERA-2"),1]]); console.log(c.fin?.s, c.grupo?.orders?.[0]?.display_id);
 // ficha con muchas fotos, textos largos y muchas variantes, sembrada en la base
 const id=sql(`select id from product where title='Blusa de algodón bordada'`); const urls=sql(`select string_agg(url,'|') from (select url from image where product_id<>'${id}' limit 7) x`).split("|");
 urls.forEach((u,i)=>sql(`insert into image(id,url,rank,product_id,created_at,updated_at) values('img_lab${i}','${u}',${i+1},'${id}',now(),now()) on conflict do nothing`));
 sql(`update product set title='Blusa de algodón bordada a mano con encaje de bolillos, manga tres cuartos y cuello redondo para ocasiones especiales de verano', description=repeat('Descripción larga de la blusa con todos los detalles del tejido, el lavado y las medidas de cada talla. ',12) where id='${id}'`);
};
E
node lab.mjs ./s8.mjs; cd - >/dev/null; q "select status,total from agestyles_agent_sale"
tel tap Cuenta; sleep 4; tel foto a2; tel atras; tel foto a3
hoja h.jpg n1.jpg a1.jpg a2.jpg a3.jpg
