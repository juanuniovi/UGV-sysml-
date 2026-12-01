# Proposal

## Why

Este es el **Bloque 1 de 2** del **Issue `#28`** (asignación oficial de `@juanuniovi` según `AGENTS.md` y `docs/plan_cierre_fases_1_2.md`), centrado en el subsistema de estaciones de control remoto (`Modelos/06_estaciones_control.sysml`, `SubsistemaEstacionesControl`) para facilitar su revisión incremental y puesta en común con el equipo antes de abordar el Bloque 2 (`Modelos/08_cargas_pago.sysml`).

Actualmente `Modelos/06_estaciones_control.sysml` presenta tres carencias para cerrar las Fases 1 y 2:
- Contiene **5 partes sin `part def`** (`estacionTrabajoRugerizada`, `selectorModoDeteccionSigiloso` en PMP y CPT, `pergolaYAuxiliares`, `grupoGeneradorAuxiliar` y `terminalManoRugerizado`).
- `selectorModoDeteccionSigiloso` no está conectado a los enlaces de mando en `PuestoMandoPortable` ni en `ConsolaPortableCPT`, dejando sin materializar en IBD la conmutación `NORMAL`/`SIGILOSO` desde todos los Equipos de Control (`RGEN-09`).
- Carece de requisitos formales verificables (`0 requirement def`, `0 satisfy`), de atributos cuantitativos (MoEs) de operación remota y de vistas propias en `Modelos/11_vistas.sysml`.

## What Changes

1. **Tipado completo y simplificación estructural en `Modelos/06_estaciones_control.sysml` (`SubsistemaEstacionesControl`)**:
   - Crear los `part def` faltantes del PMP y común: `SelectorModoDeteccion`, `EstacionTrabajoRugerizada` (sin puerto mecánico artificial de chasis), `PergolaYAuxiliaresDespliegue` (equipamiento de despliegue sin conexión mecánica forzada en IBD) y `GrupoGeneradorAuxiliar`.
   - Simplificar `ConsolaPortableCPT` (Consola Portable de Teleoperación) a una arquitectura compacta de **3 bloques** (`MandosYPantallaCPT` que integra joysticks y pantalla de vídeo directo/UAV, `SelectorModoDeteccion` y `RadioEnlaceLOSCPT`), absorbiendo carcasa rugerizada y batería como atributos de `ConsolaPortableCPT`.
   - Enriquecer los bloques existentes del PMP (`InterfazGraficaLinux`, `PantallaTactilMision`, `TerminalRadioBLOSPMP`) y `RadioEnlaceLOSCPT` con puertos (`inModoDeteccion`, `powerInput` en PMP, `hostBus`) y atributos MoE tipados con `TiposBase`.
2. **Conexiones internas IBD en `PuestoMandoPortable` y `ConsolaPortableCPT`**:
   - Conectar `selectorModoDeteccionSigiloso` a `terminalRadioBLOS.inModoDeteccion` (`c_pmp_modo_sigiloso`) y a `radioEnlaceLOS.inModoDeteccion` (`c_cpt_modo_sigiloso`).
   - En PMP, completar las conexiones reales de bus de datos (`estacionTrabajoRugerizada` → `interfazGraficaLinux`) y alimentación eléctrica desde `grupoGeneradorAuxiliar`, manteniendo intactos `rfPortBLOS`, `c_pmp_c2`, `c_pmp_video` y `c_pmp_rf`.
   - En CPT, mantener 4 conexiones directas y limpias (`c_cpt_mando`, `c_cpt_modo_sigiloso`, `c_cpt_video`, `c_cpt_rf`) preservando `rfPortLOS`.
3. **Requisitos contractuales verificables con satisfacción única y MoEs**:
   - Añadir 6 requisitos verificables (0 `require constraint { true }`) con `satisfy` único en su estación propietaria:
     - `PuestoMandoPortable`: `ReqSupervisionYModosPMP` (`ROPE-01`, `RPdO-01`), `ReqTeleoperacionYVideoUAVPMP` (`ROPE-02`, `ROPE-03`, `RPdO-07`), `ReqPortabilidadYArquitecturaPMP` (`Anexo I §1.3`, `RPdO-01`, `RPdO-05`, `RPdO-06`) y `ReqConmutacionModoDeteccionPMP` (`RGEN-09`).
     - `ConsolaPortableCPT`: `ReqTeleoperacionYVideoUAVCPT` (`Anexo I §1.3`, `ROPE-02`, `ROPE-03`) y `ReqConmutacionModoDeteccionCPT` (`RGEN-09`).
   - Incorporar MoEs de operación remota tipados con `TiposBase` (`Masa`, `Potencia`, `Tiempo`, `Longitud`) en ambas estaciones, sin inventar umbrales contractuales.
4. **Añadir 3 vistas propias de `@juanuniovi` en `Modelos/11_vistas.sysml`**:
   - Sin modificar la cabecera compartida de `import` ni las vistas previas, añadir al final de `VistasUGV` usando nombres cualificados en `expose`: `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y `vistaConexionesCPT`.

## Capabilities

### New Capabilities
- `estaciones-control`: Especificación estructural, de interconexión interna IBD, medidas de eficacia (MoEs), vistas propias y trazabilidad de requisitos contractuales del subsistema de estaciones de control remoto (`SubsistemaEstacionesControl`, `Modelos/06_estaciones_control.sysml`).

### Modified Capabilities
<!-- Ninguna capacidad existente se modifica en este Bloque 1. -->

## Auditoría contra el pliego oficial y protección de requisitos

- **Fuentes primarias auditadas (`2026-12-01`)**: `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (§1.3 pág. 100, §3.1 `RGEN-04` y `RGEN-09`, §3.4 `ROPE-01..03`, §3.6 `RPdO-01..07`).
- **Hallazgo de auditoría sobre `RGEN-04`**: Aunque el Issue `#28` cita `RGEN-04` junto a `ROPE-01..03` y `RGEN-09`, el texto literal de `RGEN-04` en el Anexo I exige únicamente la concepción nativa no tripulada del vehículo (excluyendo plataformas tripuladas robotizadas), requisito ya formalizado y satisfecho a nivel de sistema en `SistemaUGV::ReqConcepcionNativaNoTripulada` (`Modelos/09_sistema_ugv.sysml`). Para respetar la auditoría anti-alucinación y la satisfacción única (`AGENTS.md`), no se duplica `RGEN-04` en `06_estaciones_control.sysml`; las estaciones se trazan fielmente a `Anexo I §1.3`, `ROPE-01..03`, `RPdO-01/05/06/07` y `RGEN-09`.
- **Verificación literal de valores**: el único umbral numérico contractual incluido en requisitos es `numInterfacesIndependientes == 3` (`RPdO-06`: conducción, misión y control de carga útil, con conducción y misión operados por un individuo). Los MoEs de masa, potencia, autonomía, despliegue, alcance y latencia son atributos de ingeniería sin umbrales inventados.
- **Protección de requisitos existentes**: No se modifica, elimina, relaja ni contradice ningún requisito vigente. Ninguno de los 6 requisitos nuevos duplica `satisfy` de otros paquetes (`ReqModoTeleoperado` en `04_1`, `ReqDeteccionObstaculosModoSigiloso` en `04_2`, `ReqEnlaceBLOS` en `05`, `ReqConcepcionNativaNoTripulada` en `09`).

## Fuera de alcance

- `Modelos/08_cargas_pago.sysml`, sus 4 vistas propias y la actualización final de `docs/plan_cierre_fases_1_2.md` del Issue `#28` se abordarán en el **Bloque 2** (`completar-cargas-pago`) una vez validado y revisado este bloque.
- No se modifican archivos compartidos (`00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` ni la cabecera de `11_vistas.sysml`) ni archivos de otros responsables (`01`–`05`, `07`).
- No se introducen todavía `dependency` de Fase 3 hacia `Problema::*`.

## Impact

- `Modelos/06_estaciones_control.sysml` (tipado completo, conexiones IBD, 6 requisitos verificables con `satisfy` único y MoEs).
- `Modelos/11_vistas.sysml` (3 vistas propias nuevas con `expose` cualificado al final del paquete).
- `openspec/specs/estaciones-control/spec.md` (nueva especificación al archivar).
- Vistas existentes afectadas a re-verificar en Spec42: `vistaRequisitos`, `vistaConexionesSoI`, `vistaConexionesComunicaciones` y el resto de vistas declaradas en `Modelos/11_vistas.sysml`.
