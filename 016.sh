foto(){ tel tap "$1"; tel espera "Photo taken" 15; sleep 2; tel xy $2 1590; tel espera CROP 15 || { tel ui|head; }; tel tap CROP; sleep 7; }
tel xy 540 1230; tel ui | grep -i -A12 'F ropa'; tel baja; sleep 1; tel foto b0; tel ui
tel tap "Moda" ; sleep 2; tel ui; tel foto b
