tel tap "Pagar en CUP"; sleep 3; tel foto a; tel ui | sed -n 10,24p
python3 -c "
from PIL import Image,ImageDraw
i=Image.new('RGB',(600,900),'white');d=ImageDraw.Draw(i);d.text((60,200),'TRANSFERMOVIL 80510 CUP Ref 55667788',fill='black');i.save('/tmp/r.jpg')"
cat "$T/base.mjs" - > "$T/p17.mjs" <<'J'
import { readFileSync as rf } from "node:fs";
const {d}=await P(api+"/auth/customer/emailpass",{email:"yane@lab.example",password:"Laboratorio-2026"}); const h={authorization:`Bearer ${d.token}`};
const id=sql(`select id from "order" where display_id=23`);
console.log(id, JSON.stringify((await pide(`${L}/store/orders/${id}/settlement`,{h})).d));
const r=await P(`${L}/store/orders/${id}/manual-payments`,{amount:80510,currency_code:"cup",method:"transfer",reference:"TM-55667788",seller_id:moda.id,notes:"Pagado desde Transfermóvil",receipt_image:rf("/tmp/r.jpg").toString("base64")},h); console.log(r.s,JSON.stringify(r.d).slice(0,500));
J
node "$T/p17.mjs"; sleep 3
tel abre negocio; tel cierra negocio; tel abre negocio; tel tap Notificaciones; sleep 3; tel foto b; tel ui | sed -n 5,14p; tel tap "Comprobante"; sleep 5; tel foto c; tel ui; tel baja; tel foto d; tel ui | tail -40
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
