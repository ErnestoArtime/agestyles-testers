sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
m=$(ls $T/media | grep -m1 blusa); b=$(ls $T/media | grep -m1 auriculares)
sql "update store set metadata = coalesce(metadata,'{}'::jsonb) || '{\"agestyles_home\":{\"banners\":[{\"id\":\"bnr_1\",\"title\":\"Moda para cada día\",\"subtitle\":\"Ropa y complementos de La Habana.\",\"cta\":\"Ver moda\",\"active\":true,\"link\":{\"kind\":\"none\"},\"image_url\":\"https://media.lab.invalid/$m\"},{\"id\":\"bnr_2\",\"title\":\"Suena mejor\",\"subtitle\":\"Audio\",\"cta\":\"Ver\",\"active\":true,\"link\":{\"kind\":\"none\"},\"image_url\":\"https://media.lab.invalid/$b\"}],\"featured\":[]}}'::jsonb"
docker exec rd redis-cli -p 6379 flushall >/dev/null 2>&1
tel cierra tienda; tel abre tienda; sleep 4; tel foto 1; tel baja; tel foto 2; tel ui | grep "^\*" | head -20
tel tap "Guayabera" || { tel baja; tel tap "Guayabera"; } ; sleep 4; tel foto 3; tel ui | head -50; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg; tel fallos
