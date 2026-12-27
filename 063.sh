q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
for t in $(q "select tablename from pg_tables where tablename like '%role%' or tablename like '%permission%'"); do echo "== $t"; q "select * from $t limit 12" | cut -c1-400; done
grep -a "members/me" $T/puerta.log | tail -2
