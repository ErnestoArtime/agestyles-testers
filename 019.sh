cat > $T/f.sh <<'E'
foto(){ tel tap "$1"; tel espera "Photo taken" 20; sleep 3; tel xy $2 817; tel espera CROP 20; tel tap CROP; sleep 8; }
E
. $T/f.sh
bash $T/corre.sh <<'J'
const c=(x)=>console.log(x.s,JSON.stringify(x.d).slice(0,400));
const f=await P(A+"/admin/catalog-families",{handle:"camisas",name:"Camisas",category_id:"pcat_01MAV2FMVGP99GT3670F4QDFGW",fields:[{key:"material",label:"Material",type:"text",required:false,filterable:false},{key:"manga",label:"Manga",type:"select",required:true,filterable:true,options:["Corta","Larga"]}]},admin);c(f);
if(f.s<300)c(await P(A+`/admin/catalog-families/${f.d.family.id}/versions/${f.d.version.id}/publish`,{},admin));
J
tel tap "Nuevo producto"; sleep 5
foto "Añadir la foto de portada" 540; tel ui | head -12; foto "Añadir más fotos" 900; tel foto a; tel baja; sleep 1; tel ui
