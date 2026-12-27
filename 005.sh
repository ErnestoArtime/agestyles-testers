cat > $T/entra.sh <<'X'
# entra.sh <slug de la tienda>
P=$(grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4)
tel abre negocio; tel campo 0 agestylesdevelop+demo-$1@gmail.com; tel campo 1 "$P"; tel tap Continuar; sleep 7
X
cat > $T/hoja.py <<'X'
import sys; from PIL import Image
I=[Image.open(f) for f in sys.argv[2:]]; w=sum(i.width for i in I)+12*(len(I)-1); o=Image.new('RGB',(w,max(i.height for i in I)),'magenta'); x=0
for i in I: o.paste(i,(x,0)); x+=i.width+12
o.save(sys.argv[1],quality=85)
X
bash $T/entra.sh moda-malecon
tel tap Productos; sleep 5; tel foto 1; tel tap "Vestido de lino"; sleep 4; tel foto 2; tel tap "Editar producto"; sleep 4; tel foto 3; tel baja; tel foto 4; tel ui
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg; tel fallos
