# Proposal

## Why

Para completar el tercer y último bloque del **Issue `#23`** antes de que los responsables de subsistema aborden la Fase 3, es necesario sanear las discrepancias detectadas en la auditoría contra el pliego oficial dentro de los tres archivos compartidos existentes (`Modelos/00_tipos_base.sysml`, `Modelos/09_sistema_ugv.sysml` y `Modelos/10_comportamiento.sysml`):

- En `Modelos/09_sistema_ugv.sysml`, `ReqAutonomiaTotalPlataforma` (`RGEN-14`) y `ReqAutonomiaModoElectrico` (`RGEN-15`) exigen conjuntamente horas **y** kilómetros (`and`), cuando el `Anexo I` (§3.1) establece una disyunción («8 h **o** 400 km» y «2 h **o** 100 km»). Además, 4 requisitos generales conservan `require constraint { true }` sin atributos verificables (`RGEN-01/04`, `RGEN-06`, `RGEN-24/25`, `RGEN-28/29`).
- En `Modelos/10_comportamiento.sysml`, falta el modo operativo `ModoFueraDeLinea` (`ROPE-01.c`, `ROPE-07.a/c`, `RPVyA-01`), y los estados `ModoSigiloso` y `ModoDegradado` mezclan modos que el pliego trata como ortogonales (`RGEN-09` detección sigilosa, `RGEN-13` propulsión eléctrica sigilosa y `RCOM-03` aseguramiento de comunicaciones).
- En `Modelos/00_tipos_base.sysml`, faltan magnitudes físicas comunes demandadas por los subsistemas (`Energia`, `Fuerza`, `Tiempo`, `Temperatura`, `Porcentaje`).

## What Changes

1. **Sanear `Modelos/09_sistema_ugv.sysml` (`SistemaUGV`)**:
   - Corregir `ReqAutonomiaTotalPlataforma` (`RGEN-14`) de `and` a **`or`**: `ugv.autonomiaTotalHoras >= 8.0 or ugv.autonomiaTotalKm >= 400.0`.
   - Corregir `ReqAutonomiaModoElectrico` (`RGEN-15`) de `and` a **`or`**: `ugv.autonomiaElectricaHoras >= 2.0 or ugv.autonomiaElectricaKm >= 100.0`.
   - Concretar los 4 requisitos con `require constraint { true }` mediante atributos verificables en `PlataformaUGV` y `SistemaUGVPesadoDual`:
     - `ReqConcepcionNativaNoTripulada` (`RGEN-01`, `RGEN-04`): `soi.esNativoNoTripulado and soi.gobiernoRemotoPMP`.
     - `ReqResistenciaAmbiental` (`RGEN-06`, §6): `ugv.resistenteAgentesAmbientales and ugv.tempMinOperacionC <= -30.0`.
     - `ReqEstibaTransporteEstrategico` (`RGEN-24`, `RGEN-25`): `ugv.estibaAereaSTANAG3400 and ugv.estibaTerrestreUNE12195`.
     - `ReqEstabilidadPuntosInterfaz` (`RGEN-28`, `RGEN-29`): `ugv.estabilidadPreservadaConYSinCarga`.
   - Mantener intactos `ReqCapacidadArrastreRemolque` (`RGEN-10`, `RLT1-14`), el resto de atributos, partes, conexiones y relaciones `satisfy`.
2. **Alinear `Modelos/10_comportamiento.sysml` (`ComportamientoUGV`) con el CONOPS del pliego (`ROPE-01`, `ROPE-07`, `RGEN-09`, `RGEN-13`, `RCOM-03`, `RPVyA-01`)**:
   - Actualizar `ModosOperacionUGVStateMachine` (conservando su nombre para preservar `VistasUGV::vistaModosOperacion` sin cambios en `11_vistas.sysml`) incorporando `ModoFueraDeLinea` y los modos operativos `Apagado`, `ModoFueraDeLinea`, `ModoTeleoperado` y `ModoAutonomo` con sus transiciones del ciclo de misión (`ROPE-07`).
   - Declarar de forma limpia y ortogonal las 3 máquinas de estados independientes exigidas por `RPVyA-01`:
     - `ModoDeteccionStateMachine` (`NORMAL` / `SIGILOSO`, `RGEN-09`).
     - `ModoPropulsionStateMachine` (`HIBRIDO` / `ELECTRICO_SIGILOSO`, `RGEN-11`, `RGEN-13`).
     - `ModoAseguramientoCommsStateMachine` (`NORMAL` / `DEGRADADO`, `RCOM-03`, `RCOM-04`).
3. **Ampliar `Modelos/00_tipos_base.sysml` (`TiposBase`) de forma 100 % retrocompatible**:
   - Añadir las magnitudes físicas: `Energia`, `Fuerza`, `Tiempo`, `Temperatura` y `Porcentaje` (`:> Real`).
   - Conservar intactos los 4 puertos genéricos (`MechanicalMountPort`, `ElectricalPowerPort`, `DataBusPort`, `RFPort`) sin introducir direccionalidad todavía para no romper conexiones existentes en `03`, `05`, `06` y `09` antes de la coordinación de Fase 3.
4. **Actualizar el estado del Issue `#23` en `docs/plan_cierre_fases_1_2.md`** reflejando el cierre completo de sus 3 bloques.

## Capabilities

### New Capabilities
- `comportamiento-y-tipos-base`: especificación de las magnitudes físicas comunes en `Modelos/00_tipos_base.sysml` y de la separación de modos operativos y ortogonales (`RPVyA-01`) en `Modelos/10_comportamiento.sysml`.

### Modified Capabilities
- `sistema-ugv-requisitos-generales`: se modifican `Autonomia energetica global e hibrida silenciosa a nivel plataforma` (`and` → `or` conforme a `RGEN-14` y `RGEN-15`) y `Condiciones generales de concepcion nativa, resistencia ambiental, estiba y estabilidad` (sustitución de `{ true }` por restricciones verificables).

## Protección de requisitos y autorización explícita

- **Fuentes primarias auditadas (`2026-11-30`)**: `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (§1.5, §3.1 `RGEN-01..29`, §3.2 `RLT1-07..14`, §3.4 `ROPE-01`, §3.5 `ROPE-07`, §3.8 `RCOM-03/04`, §3.10 `RPVyA-01` y §6 pág. 141).
- **Requisitos existentes modificados (`openspec/specs/sistema-ugv-requisitos-generales/spec.md` y `Modelos/09_sistema_ugv.sysml`)**:
  1. `ReqAutonomiaTotalPlataforma` (`RGEN-14`): cambia `and` → `or` para reflejar literalmente «8 h o 400 km» del pliego.
  2. `ReqAutonomiaModoElectrico` (`RGEN-15`): cambia `and` → `or` para reflejar literalmente «2 h o 100 km» del pliego.
  3. `ReqConcepcionNativaNoTripulada` (`RGEN-01/04`), `ReqResistenciaAmbiental` (`RGEN-06`), `ReqEstibaTransporteEstrategico` (`RGEN-24/25`) y `ReqEstabilidadPuntosInterfaz` (`RGEN-28/29`): pasan de `require constraint { true }` a restricciones evaluables sobre atributos tipados sin relajar ni contradecir el pliego.
- **Autorización registrada**: confirmada explícitamente por `@juanuniovi` el `2026-12-01` tras la exposición detallada de cada requisito afectado y su impacto técnico.

## Fuera de alcance

- El tipado direccional (`in`/`out item`) de los puertos genéricos de `00_tipos_base.sysml` queda reservado para el arranque coordinado de la Fase 3 con los 5 responsables.
- No se editan archivos de subsistemas individuales (`01`–`08`) ni `Modelos/11_vistas.sysml`.

## Impact

- `Modelos/00_tipos_base.sysml` (ampliación aditiva de 5 `attribute def`).
- `Modelos/09_sistema_ugv.sysml` (corrección `and` → `or` en `RGEN-14/15`, atributos y condiciones verificables en 4 requisitos).
- `Modelos/10_comportamiento.sysml` (actualización de `ModosOperacionUGVStateMachine` + 3 máquinas de estados ortogonales `RPVyA-01`).
- `docs/plan_cierre_fases_1_2.md` (estado final del Issue `#23`).
- `openspec/specs/sistema-ugv-requisitos-generales/spec.md` (actualizada) y `openspec/specs/comportamiento-y-tipos-base/spec.md` (nueva al archivar).
- Vistas afectadas: `vistaRequisitos` y `vistaModosOperacion` en `Modelos/11_vistas.sysml` (sin necesidad de editar `11_vistas.sysml`; validación requerida en Spec42 antes de integrar en `main`).
