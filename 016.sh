ps -eo pid,lstart,args | grep -i medusa | grep -v grep | cut -c1-160; tail -5 $T/api.log
P=$(ss -ltnp | grep 19081 | grep -oE 'pid=[0-9]+' | cut -d= -f2 | sort -u); echo "escucha $P"; kill $P; sleep 3
. $T/api.env; cd $LAB/src/apps/commerce-api; nohup pnpm start > $T/api.log 2>&1 &
for i in $(seq 60); do curl -fs http://127.0.0.1:19081/health && break; sleep 2; done; ss -ltnp | grep 19081
tel foto 0; tel ui | grep -iE "guardar|cambios sin|Ubic"; 
