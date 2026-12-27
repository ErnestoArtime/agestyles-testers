cat > $T/f.sh <<'E'
foto(){ [ -n "$1" ] && tel tap "$1"; tel espera "Photo taken" 20; sleep 3; tel tap "Photo taken" $2; tel espera CROP 20; tel tap CROP; sleep 8; }
E
. $T/f.sh
bash $T/corre.sh <<'J'
const c=(x)=>console.log(x.s,JSON.stringify(x.d).slice(0,400));
const f=await P(A+"/admin/catalog-families",{handle:"camisas",name:"Camisas",category_id:"pcat_01MAV2FMVGP99GT3670F4QDFGW",fields:[{attribute_handle:"material",key:"Material",type:"text",required:false,comparable:true,options:[]},{attribute_handle:"manga",key:"Manga",type:"select",required:true,comparable:true,filterable:true,options:["Corta","Larga"]}]},admin);c(f);
if(f.s<300)c(await P(A+`/admin/catalog-families/${f.d.family.id}/versions/${f.d.version.id}/publish`,{},admin));
J
foto "" 1; foto "Añadir más fotos" 2; tel foto a; tel baja; sleep 1; tel ui; tel foto b; hoja h.jpg a.jpg b.jpg
