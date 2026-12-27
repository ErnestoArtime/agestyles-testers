. $T/ir.sh; c() { grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4; }
tel foto C0
$T/e2.sh agestylesdevelop+demo-moda-malecon@gmail.com $(c moda-malecon); tel tap Más; tel tap "Equipo y permisos"; sleep 5; tel baja 1; tel tap "Nadia Nueva"; sleep 1; tel tap "Cambiar permisos"; sleep 1; tel foto C1; tel tap "Solo lectura"; sleep 4; tel sube 3; tel foto C2; $T/u.sh 14
tel baja 1; tel tap "Nadia Nueva"; sleep 1; tel tap "Revocar acceso"; sleep 2; $T/u.sh 8; tel tap "Quitar del equipo"; sleep 4; tel sube 3; $T/u.sh 6
$T/e2.sh admin@lab.example Laboratorio-2026; ir Tiendas; tel tap "Tienda Zoila"; sleep 3; tel tap "Eliminar tienda"; sleep 4; tel foto C3; $T/u.sh 14; tel campo 0 "Tienda Zoila"; tel atras; tel tap "Eliminar definitivamente"; sleep 6; tel foto C4; $T/u.sh 10
hoja h.jpg C0.jpg C1.jpg C2.jpg C3.jpg C4.jpg
