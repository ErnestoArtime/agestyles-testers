cat > $T/f.sh <<'E'
ir(){ local p=com.eavlabs.agestyles.buyerlab s=agestyles-buyer-lab; [ $1 = n ] && p=com.eavlabs.agestyles.businesslab s=agestyles-business-lab
 adb shell am start -W -a android.intent.action.VIEW -d "$s:///$2" $p >/dev/null 2>&1; sleep ${3:-4}; }
db(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
red(){ curl -s "http://127.0.0.1:8787/_lab?ms=${1:-0}&fallo=${2:-0}"; }
# chicos: tocables sin nombre o <44dp
chicos(){ tel ui | python3 -c "
import sys,re
m=float('${1:-115}')
for l in sys.stdin:
  if not l.startswith('*'): continue
  g=re.search(r'\[(-?\d+),(-?\d+) (\d+)x(\d+)\]',l)
  if not g: continue
  x,y,w,h=map(int,g.groups())
  if 'sin nombre' in l or ((w<m-2 or h<m-2) and w>20 and y+h<2300 and y>250): print('CHICO',l.strip())
"; }
E
. $T/f.sh
tel tap Azul; tel ui | tail -5; tel tap "Agregar"; sleep 3; tel foto agregado; tel ui | head -12
for s in favorites stores notifications compare account/login account/register "?x=1"; do ir t $s; n=$(echo $s|tr '/?' '__'); tel foto "$n"; echo "== $s"; chicos; done
hoja a.jpg agregado.jpg favorites.jpg stores.jpg notifications.jpg; hoja b.jpg compare.jpg account_login.jpg account_register.jpg _x=1.jpg
tel ui | grep F
