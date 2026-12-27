pon 0 "BELLA10"; pon 1 "150"; tel ui | grep '^.F'
tel tap "Crear cupón"; sleep 2; tel foto a; tail -1 $T/puerta.log
c=0; tel ui | grep '^.F'; 
