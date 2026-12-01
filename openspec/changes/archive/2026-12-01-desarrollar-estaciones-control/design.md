# Design

## Context

Este diseño corresponde al **Bloque 1 de 2** del **Issue `#28`** sobre `Modelos/06_estaciones_control.sysml` (`SubsistemaEstacionesControl`) y sus 3 vistas propias en `Modelos/11_vistas.sysml`. Se separa del Bloque 2 (`Modelos/08_cargas_pago.sysml`) para permitir una evaluación clara y una presentación directa al equipo de cada subsistema.

## Goals / Non-Goals

**Goals:**
- Eliminar el 100 % de las partes sin tipar en `06_estaciones_control.sysml` (5 partes), dotándolas de `part def`, puertos de `TiposBase`, conexiones internas IBD y atributos MoE.
- Conectar `selectorModoDeteccionSigiloso` hacia los enlaces de mando en `PuestoMandoPortable` y `ConsolaPortableCPT` (`RGEN-09`).
- Incorporar 6 requisitos verificables sin `{ true }` y con satisfacción única (`satisfy`) en su estación correspondiente.
- Añadir 3 vistas propias (`vistaEstructuraEstacionesControl`, `vistaConexionesPMP`, `vistaConexionesCPT`) en `Modelos/11_vistas.sysml` usando nombres cualificados en `expose`.
- Preservar al 100 % la compatibilidad con `Modelos/09_sistema_ugv.sysml` y todas las vistas existentes.

**Non-Goals:**
- No editar `Modelos/08_cargas_pago.sysml` ni `docs/plan_cierre_fases_1_2.md` (reservados al Bloque 2 `completar-cargas-pago`).
- No editar archivos compartidos (`00`, `09`, `10` ni la cabecera de `11_vistas.sysml`) ni archivos de otros responsables.
- No añadir `import` de subsistemas hermanos (`04_2`, `05`); `SubsistemaEstacionesControl` importa únicamente `ScalarValues::*` y `TiposBase::*`.
- No duplicar requisitos ya satisfechos en otros paquetes (`RGEN-04` en `09`, `RCOM-02` en `05`, `ReqModoTeleoperado` en `04_1`, `ReqDeteccionObstaculosModoSigiloso` en `04_2`).

## Decisions

### 1. Tipado de subpartes, depuración de puertos y simplificación de la CPT
- **Decisión**: mantener únicamente `private import ScalarValues::*;` y `private import TiposBase::*;`, reutilizando `DataBusPort`, `ElectricalPowerPort` y `RFPort`.
- **Revisión de diseño incorporada tras revisión técnica de `@juanuniovi`**:
  - En `PuestoMandoPortable`, `EstacionTrabajoRugerizada` **no declara `chassisMount`** (no se monta en ningún chasis del UGV) y `PergolaYAuxiliaresDespliegue` permanece como equipamiento auxiliar de campaña en el BDD sin conexión mecánica artificial en el IBD.
  - En `ConsolaPortableCPT` (Consola Portable de Teleoperación), se simplifica la estructura a **3 bloques** (`MandosYPantallaCPT` que unifica joysticks/botones y pantalla de vídeo directo/UAV, `SelectorModoDeteccion` y `RadioEnlaceLOSCPT`), absorbiendo carcasa rugerizada (`gradoProteccionIP`) y batería (`autonomiaBateriaCPTHoras`) como atributos de la propia `ConsolaPortableCPT`.
- **Bloques `part def` internos (9 bloques)**:
  - Común (1): `SelectorModoDeteccion` (`outComandoModoDeteccion : DataBusPort`).
  - CPT (2): `MandosYPantallaCPT` (`outComandos`, `inVideo`) y `RadioEnlaceLOSCPT` (`inComandos`, `inModoDeteccion`, `outVideo`, `rfPort`).
  - PMP (6): `EstacionTrabajoRugerizada` (`powerInput`, `dataBus`), `InterfazGraficaLinux` (`hostBus`, `outMandoC2`), `PantallaTactilMision` (`powerInput`, `inVideo360`), `TerminalRadioBLOSPMP` (`powerInput`, `inMandoC2`, `inModoDeteccion`, `outVideo360`, `rfPort`), `PergolaYAuxiliaresDespliegue` (sin puertos forzados) y `GrupoGeneradorAuxiliar` (`powerOutput`).

### 2. Interconexión interna IBD de PMP y CPT (12 conexiones reales)
- **PMP (`PuestoMandoPortable` — 8 conexiones)**: conserva `c_pmp_c2`, `c_pmp_video`, `c_pmp_rf` y añade `c_pmp_modo_sigiloso` (`selectorModoDeteccionSigiloso.outComandoModoDeteccion` → `terminalRadioBLOS.inModoDeteccion`), `c_pmp_bus_host` y las tres líneas de alimentación desde `grupoGeneradorAuxiliar.powerOutput` (`c_pmp_pwr_estacion`, `c_pmp_pwr_pantalla`, `c_pmp_pwr_radio`).
- **CPT (`ConsolaPortableCPT` — 4 conexiones)**: `c_cpt_mando` (`mandosYPantalla.outComandos` → `radioEnlaceLOS.inComandos`), `c_cpt_modo_sigiloso` (`selectorModoDeteccionSigiloso.outComandoModoDeteccion` → `radioEnlaceLOS.inModoDeteccion`), `c_cpt_video` (`radioEnlaceLOS.outVideo` → `mandosYPantalla.inVideo`) y `c_cpt_rf` (`radioEnlaceLOS.rfPort` → `rfPortLOS`).

### 3. Requisitos verificables de 1 nivel y satisfacción única
- **Decisión**: cada `require constraint` evalúa atributos directos del `subject` (`pmp.<attr>` o `cpt.<attr>`) conforme al patrón validado en Spec42 en el resto del repositorio, con `satisfy` únicamente dentro de `PuestoMandoPortable` (4 requisitos) y `ConsolaPortableCPT` (2 requisitos).

### 4. Vistas propias en `Modelos/11_vistas.sysml`
- **Decisión**: añadir al final de `VistasUGV` 1 `GeneralView` (`vistaEstructuraEstacionesControl`) y 2 `InterconnectionView` de 1 solo `part def` cada una (`vistaConexionesPMP` y `vistaConexionesCPT`), siguiendo el patrón validado de `vistaInternaComunicaciones` y `vistaConexionesPlantaMotriz`.

### 5. Estrategia de validación
- `openspec validate desarrollar-estaciones-control --strict` (0 errores, 0 avisos).
- `spec42 check Modelos` (0 errores, 0 avisos) y `spec42 diagram Modelos --view <vista>` sobre el 100 % de las vistas (14 existentes + 3 nuevas = 17 vistas).

## Risks / Trade-offs

- **[Impacto en `vistaConexionesSoI` y `vistaConexionesComunicaciones` al añadir puertos internos en PMP/CPT]** → Mitigación: los puertos externos `rfPortBLOS` y `rfPortLOS` no cambian de nombre ni tipo, y se verificará explícitamente el renderizado de ambas vistas con `spec42 diagram Modelos --view ...`.
- **[Integración en `main` diferida hasta completar ambos bloques del Issue `#28`]** → Mitigación: este bloque se valida y archiva en la rama `feat/issue-28-estaciones-y-cargas` (o puede revisarse/evaluarse en local con el equipo) sin hacer micro-merges fragmentarios a `main` hasta que el usuario decida cuándo integrar.
