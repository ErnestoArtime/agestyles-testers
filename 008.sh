for t in "Finalizar compra" "Continuar" "Ir a pagar" "Comprar" "Tramitar"; do tel tap "$t" && break; done; sleep 5; tel foto b; tel ui | head -60
