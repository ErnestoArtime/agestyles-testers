base64 -d > $T/rol.sh <<'ZZ'
IyEvdXNyL2Jpbi9lbnYgYmFzaAojIHJvbC5zaCBwcmVmaWpvIGNvcnJlbyBjbGF2ZQpwPSQxOyAk
VC9lMi5zaCAiJDIiICIkMyI7IGVjaG8gIiMjIyMjICQyIgp1KCkgeyB0ZWwgdWkgfCBncmVwIC12
ICJBYnJpciBtZW7Dulx8Tm90aWZpY2FjaW9uZXMgXFs5NDkiIHwgZ3JlcCAiXlwqXHxeICohXHxO
byBzZVx8U29sb1x8cGVybWlzIiB8IHNlZCAncy8gXFtbMC05LF0qIFswLTl4XSpcXS8vJyB8IGdy
ZXAgLXYgIlJlc3VtZW4kXHxeXCogUHJvZHVjdG9zJFx8XlwqIEludmVudGFyaW8kXHxeXCogUGVk
aWRvcyRcfF5cKiBNw6FzJCIgfCBoZWFkIC0kezE6LTE4fTsgfQp0ZWwgZm90byAke3B9MDsgZWNo
byAiLS0gcmVzdW1lbiI7IHU7IHRlbCB1aSB8IGdyZXAgIjIxODggIiB8IHNlZCAncy8gXFsuKi8v
JyB8IHRyICdcbicgJyAnCmZvciB0IGluIFByb2R1Y3RvcyBJbnZlbnRhcmlvIFBlZGlkb3MgTcOh
czsgZG8gaWYgdGVsIHVpIHwgZ3JlcCAtcSAiJHQgXFsuKiwyMTg4IjsgdGhlbiB0ZWwgdGFwICR0
OyBzbGVlcCA0OyB0ZWwgZm90byAke3B9XyR0OyBlY2hvICItLSAkdCI7IHU7IGZpOyBkb25lCg==
ZZ
chmod +x $T/rol.sh; c() { grep "demo-$1@" $T/cuentas.txt | grep -oE '"password":"[^"]+' | cut -d'"' -f4; }
$T/rol.sh a admin-moda@lab.example Laboratorio-2026
$T/rol.sh g agestylesdevelop+demo-moda-gestor@gmail.com $(c moda-gestor)
$T/rol.sh i agestylesdevelop+demo-electrohogar-almacen@gmail.com $(c electrohogar-almacen)
$T/rol.sh l agestylesdevelop+demo-jugueteria-lectura@gmail.com $(c jugueteria-lectura)
hoja A.jpg a0.jpg a_Inventario.jpg a_Pedidos.jpg a_Más.jpg; hoja G.jpg g0.jpg g_Inventario.jpg g_Pedidos.jpg g_Más.jpg; hoja I.jpg i0.jpg i_Inventario.jpg i_Más.jpg; hoja Lh.jpg l0.jpg l_Productos.jpg l_Inventario.jpg l_Pedidos.jpg
tel fallos | tail -5
