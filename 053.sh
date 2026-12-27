. $T/f.sh
adb shell cmd uimode night no; tel cierra negocio; tel abre negocio
# familia v2
sec Codificadores c >/dev/null; tel tap Familias; sleep 2; tel tap "Equipos Lab"; sleep 3; tel tap "Editar caracter"; sleep 1; tel baja; tel tap "Añadir característica"; sleep 1; tel baja; c 2 "Garantia"; tel tap "Publicar nueva versión"; sleep 6; tel foto v2; tel ui | head -12
tel tap Cerrar 1
# marca: volver a ofrecer; talla en ficha
tel tap Marcas; sleep 1; tel tap "Lab Marca Plus"; sleep 1; tel tap "Volver a ofrecerla"; sleep 4; u | grep -A3 "Lab Marca\|vuelve"
# persistencia
sec Planes p >/dev/null; tel tap "Planes (1)"; sleep 1; tel tap "Basico Lab"; sleep 2; tel ui | grep "F "; c 2 "10"; for i in 1 2 3 4 5 6; do tel baja; done; tel tap "Guardar plan"; sleep 3; tel foto pl; u | tail -6
tel ui | grep "Cómo pagan"; adb shell input swipe 900 490 200 490 300; sleep 1; tel tap "Cómo pagan"; sleep 1; tel foto cp; u
hoja h.jpg v2.jpg pl.jpg cp.jpg
