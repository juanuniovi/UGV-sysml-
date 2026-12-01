# Tasks

## 1. Fuente canónica en `AGENTS.md`

- [x] 1.1 Actualizar la sección «Coordinación entre responsables de subsistema» de `AGENTS.md` incorporando la tabla oficial de responsables de los 14 archivos `.sysml` de `Modelos/` (los 5 integrantes operativos y los archivos compartidos sin coordinador de referencia) y reflejando que la tabla es la fuente oficial alineada con los *issues* de GitHub; verificar que los 14 archivos de `Modelos/*.sysml` figuran en la tabla sin omisiones ni duplicados.

## 2. Documentación del proyecto (`README.md` y `docs/README.md`)

- [x] 2.1 Incorporar la tabla oficial de responsables de los 14 archivos `.sysml` en `README.md` (sección «Estructura de Archivos») de forma exacta a `AGENTS.md`, verificando coincidencia 1:1 de archivos y responsables.
- [x] 2.2 Actualizar en `docs/README.md` la referencia a «11 módulos `.sysml`» para reflejar los 14 archivos `.sysml` actuales y comprobar que el documento queda coherente.

## 3. Panel web de coordinación (`app.js` y `docs/app.js`)

- [x] 3.1 Actualizar `EQUIPO_CANONICO` en `app.js` para dejar únicamente a los 5 integrantes operativos (`juan`, `pelayo`, `jose`, `eloy`, `cesar`), corrigiendo el `loginPrincipal` de Pelayo a `PelayoPacheRodriguez` (conservando sus alias anteriores), y verificar sintaxis con `node --check app.js`.
- [x] 3.2 Actualizar `ARCHIVOS_REPOSITORIO`, el renderizado/filtro de archivos compartidos (`autorId: "equipo"` mostrado como «Compartido (equipo)» en vez de recurrir a `EQUIPO_CANONICO[0]`) y `obtenerTareasPorDefecto()` en `app.js` para reflejar los 14 `.sysml` reales y sus responsables oficiales; verificar con `node --check app.js`.
- [x] 3.3 Sincronizar `docs/app.js` con `app.js` y verificar paridad exacta ejecutando `diff -q app.js docs/app.js` sin diferencias.

## 4. Validación transversal y trazabilidad

- [x] 4.1 Ejecutar `openspec validate asignacion-responsables-sysml --strict` y verificar 0 errores y 0 avisos en los artefactos de OpenSpec.
- [x] 4.2 Verificar coherencia cruzada entre `AGENTS.md`, `README.md`, `app.js`, `docs/app.js` y el delta `specs/coordinacion-entre-responsables/spec.md`, y confirmar mediante `git status --short --branch` que no se ha modificado ningún archivo de `Modelos/*.sysml` (sin impacto sobre Spec42; si Spec42 está disponible, registrar comprobación de integridad o documentar que no hubo cambios en `Modelos/`).

## Workflow follow-up

- Opcional (solo tras confirmación explícita del usuario): crear en GitHub los *issues* de subsistema pendientes (`06_estaciones_control.sysml`, `07_uav_cenital.sysml`, `08_cargas_pago.sysml`) con sus respectivos asignados para mantener paridad 1:1 con GitHub Issues.
- Aplicar los retoques adicionales que el usuario desee hacer en la rama `docs/asignacion-responsables-sysml`.
- Archivar el cambio con `opsx-archive` una vez completadas y verificadas todas las tareas, consolidando `openspec/specs/coordinacion-entre-responsables/spec.md`.
- Acordar con el equipo la integración en `main` al afectar al archivo compartido `AGENTS.md`.
