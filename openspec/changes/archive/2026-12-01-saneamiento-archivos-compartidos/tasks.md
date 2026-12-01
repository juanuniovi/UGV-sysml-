# Tasks

## 1. Ampliación de magnitudes físicas (`Modelos/00_tipos_base.sysml`)

- [x] 1.1 Añadir en `Modelos/00_tipos_base.sysml` las magnitudes `Energia`, `Fuerza`, `Tiempo`, `Temperatura` y `Porcentaje` (`:> Real`), manteniendo intactos los 4 `port def` existentes; verificar con `git diff Modelos/00_tipos_base.sysml` que el cambio es estrictamente aditivo y con llaves balanceadas.

## 2. Saneamiento de requisitos generales (`Modelos/09_sistema_ugv.sysml`)

- [x] 2.1 Corregir `ReqAutonomiaTotalPlataforma` (`RGEN-14`) y `ReqAutonomiaModoElectrico` (`RGEN-15`) sustituyendo `and` por `or`, añadir los atributos verificables en `PlataformaUGV` y `SistemaUGVPesadoDual` (aprovechando `Velocidad`, `Longitud`, `Tiempo` y `Temperatura` de `TiposBase`) y reemplazar los 4 `require constraint { true }` (`RGEN-01/04`, `RGEN-06`, `RGEN-24/25`, `RGEN-28/29`) por restricciones evaluables; verificar que no queda ningún `require constraint { true }` en `09_sistema_ugv.sysml` y que las conexiones y relaciones `satisfy` permanecen intactas sin duplicados.

## 3. Alineación de modos con el CONOPS (`Modelos/10_comportamiento.sysml`)

- [x] 3.1 Actualizar `ComportamientoUGV::ModosOperacionUGVStateMachine` incorporando `ModoFueraDeLinea` (`ROPE-01.c`, `ROPE-07`) y sus transiciones entre `Apagado`, `ModoFueraDeLinea`, `ModoTeleoperado` y `ModoAutonomo`, y añadir las 3 máquinas de estados ortogonales `ModoDeteccionStateMachine` (`NORMAL`/`SIGILOSO`, `RGEN-09`), `ModoPropulsionStateMachine` (`HIBRIDO`/`ELECTRICO_SIGILOSO`, `RGEN-11/13`) y `ModoAseguramientoCommsStateMachine` (`NORMAL`/`DEGRADADO`, `RCOM-03/04`); verificar que el nombre `ModosOperacionUGVStateMachine` se preserva para `VistasUGV::vistaModosOperacion`.

## 4. Actualización de seguimiento (`docs/plan_cierre_fases_1_2.md`)

- [x] 4.1 Actualizar la fila del Issue `#23` en `docs/plan_cierre_fases_1_2.md` reflejando la finalización de sus tres bloques (`analisis_necesidad_UGV.md`, `00_problema.sysml` y saneamiento de `00_tipos_base`/`09_sistema_ugv`/`10_comportamiento`).

## 5. Validación final (OpenSpec y Spec42)

- [x] 5.1 Ejecutar `openspec validate saneamiento-archivos-compartidos --strict` y verificar 0 errores y 0 avisos, más comprobación estática de llaves, tipos, ausencia de `{ true }` en `09_sistema_ugv.sysml` y satisfacción única de requisitos.
- [x] 5.2 Validar en Spec42 (`0 errores`, `0 avisos` y renderizado de `vistaRequisitos`, `vistaModosOperacion` y todas las demás vistas declaradas en `Modelos/11_vistas.sysml`); si el CLI `spec42` no está disponible en el entorno del agente, documentar explícitamente la validación pendiente para confirmación local en VS Code antes de fusionar en `main`. *(Validado en VS Code/Spec42 por `@juanuniovi` el 2026-12-01.)*

## Workflow follow-up

- Confirmar en VS Code/Spec42 0 errores, 0 avisos y renderizado de todas las vistas.
- Archivar el cambio con `opsx-archive`, consolidando `openspec/specs/sistema-ugv-requisitos-generales/spec.md` y `openspec/specs/comportamiento-y-tipos-base/spec.md`.
- Tras validación Spec42 y confirmación del usuario: fusionar en `main`, hacer `push`, eliminar la rama temporal y cerrar el Issue `#23`.
