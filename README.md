# Clientes virtuales de AgeStyles

Dos agentes de Claude usan la app Tienda en móviles Android virtuales, como clientes nuevos, y
dejan un informe con capturas. No compran: la app de prueba solo puede consultar la tienda real
(`agestyles/guard.mjs`).

- **Lanzar:** cambiar `agestyles/lanzar.txt` y subirlo a `main`, o el botón «Run workflow» de *Agent testers*.
- **Recoger:** `bash agestyles/recoger.sh <id>`. Los informes se publican cifrados; la clave privada está fuera del repositorio.
- **Clientes:** `personas.json`. **Instrucciones:** `briefs/agestyles.md`.
- **Secreto necesario:** `CLAUDE_CODE_OAUTH_TOKEN` (de `claude setup-token`).

Basado en [mobile-agent-testers](https://github.com/pierridotite/mobile-agent-testers) de Pierre Raffalli,
versión `3d2217c`, licencia MIT (`LICENSE`), con cambios.
