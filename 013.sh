export PATH="$LAB/agestyles/lab:$PATH"
db(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "select i.sku,l.stocked_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku in ('DEMO-MODA-MALECON-VESTIDO-LINO-1','DEMO-MODA-MALECON-BLUSA-ALGODON-1') order by 1" | tr '\n' ' '; echo; }
db; tel tap "Guardar existencias"; sleep 4; tel foto g; tel ui | sed -n 2,12p; db
fin=$(( $(date +%s)+330 )); i=0; A=0; B=0; NA=0; NB=0
while [ $(date +%s) -lt $fin ]; do i=$((i+1)); entra.sh moda-malecon >/dev/null; tel tap Productos >/dev/null; [ $((i%2)) = 0 ] && sleep 5
 tel tap "Blusa de algodón" || continue; sleep 2; s=$(tel ui | grep -m1 -o "DEMO-MODA-MALECON-[A-Z-]*"); case "$s" in *BLUSA*) m=0;; *VESTIDO*) m=1;; *) echo "$i sin ficha"; continue;; esac
 if [ $((i%2)) = 0 ]; then NB=$((NB+1)); B=$((B+m)); else NA=$((NA+1)); A=$((A+m)); fi; echo "$i $s"; done
echo "sin esperar: $A mal de $NA; esperando 5 s: $B mal de $NB"
