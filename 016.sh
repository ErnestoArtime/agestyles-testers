. $T/f.sh
tel tap Cerrar 1
tel tap "Lab Marca: editar"; sleep 1; tel foto e0; c 0 " Plus"; tel tap "Guardar cambios"; sleep 4; u | tail -3
tel tap "Lab Marca Plus: editar"; sleep 1; tel tap "Dejar de ofrecerla"; sleep 1; tel foto e1; tel tap "Dejar de ofrecerla" ; sleep 4; tel foto e2; u | tail -4
tel tap "Añadir 155"; sleep 8; tel foto e3; u | head -20
c 0 "loreal"; u | sed -n 4,14p; tel tap "Borrar búsqueda"; c 0 "L'Or"; u | sed -n 4,14p;tel tap "Borrar búsqueda"
tel tap Tallas; tel tap "Talla de anillo"; tel campo 0 "44"; tel foto kb; tel atras; tel atras
tel tap Familias; sleep 2; tel foto f0; tel tap "Nueva familia"; sleep 1; tel tap "Crear y publicar"; sleep 1; tel foto f1; u
hoja h.jpg e0.jpg e1.jpg e2.jpg e3.jpg; hoja h2.jpg kb.jpg f0.jpg f1.jpg
