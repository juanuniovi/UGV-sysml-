# Proposal

## Why

Una vez cerradas las Fases 1 y 2 del subsistema de barcaza (Issue `#24`), la **Fase 3 (Diseño de la Solución — `robotica26.dieecs.com/fase-3`)** requiere formalizar los requisitos verificables de sistema con prefijo `SR-`, su trazabilidad `dependency` hacia el Dominio del Problema (`Modelos/00_problema.sysml`) y la procedencia de la arquitectura lógica. Este cambio aborda únicamente el **Bloque 3A** (`Modelos/01_barcaza.sysml` — requisitos `SR-EST-01..05` y trazabilidad `dependency`), dejando los flujos tipados con dirección para el Bloque 3B y el tren de rodaje para los Bloques 3C y 3D.

## What Changes

- **Importación del paquete `Problema` en `Modelos/01_barcaza.sysml`:**
  - Añadir `private import Problema::*;` para referenciar `SN_*`, `MOE_*`, `Func_*` y `SubsistemaEstructuralConceptual`.
- **Definición local de `requirement def SysReq`:**
  - Incorporar `SysReq` localmente en `SubsistemaBarcaza` con `pliego : String`, `prioridad : String` y `verificacion : String` (siguiendo la convención de `04_2_navegacion.sysml` y `04_3_iluminacion.sysml` sin tocar `00_tipos_base.sysml`).
- **Requisitos de sistema de Fase 3 (`SR-EST-01..05`) con doble `dependency`:**
  - Conservar intactos los 5 `requirement def Req*` existentes y añadir los 5 requisitos `SR-EST-01..05` (`shall`, valor + unidad, `pliego`, `prioridad`, `verificacion`, `require constraint`):
    - `SR-EST-01` (tara `3500..7000 kg`, `RLT1-06`, `must`, `ensayo`) → `derivado de` `Problema::SN_MOV_01`, `refina` `Problema::MOE_01`.
    - `SR-EST-02` (barcaza común modular con ≥ 3 interfaces, `RGEN-03`, `must`, `inspección`) → `derivado de` `Problema::SN_MOD_01`, `refina` `Problema::Func_SoportarYProteger`.
    - `SR-EST-03` (casco en V STANAG ≥ 1, `RGEN-03` + derivado interno, `must`, `análisis o simulación`) → `derivado de` `Problema::SN_PRO_01`, `refina` `Problema::Func_SoportarYProteger`.
    - `SR-EST-04` (cabestrante motorizado ≥ 50 kN + eslingas, `RGEN-23` + derivado interno, `must`, `ensayo`) → `derivado de` `Problema::SN_LOG_01`, `refina` `Problema::Func_SoportarYProteger`.
    - `SR-EST-05` (gancho STANAG 4101 ≥ 3000 kg, `RGEN-10`, `must`, `ensayo`) → `derivado de` `Problema::SN_LOG_01`, `refina` `Problema::MOE_12`.
- **Trazabilidad lógica (`procede de`) y satisfacción (`satisfy`):**
  - Declarar `dependency from BarcazaEstructural to Problema::SubsistemaEstructuralConceptual; // procede de`.
  - Asignar `satisfy` único de cada `SR-EST-01..05` en `BarcazaEstructural` (directamente o `by` la subparte correspondiente: `chasisProtegidoEnV`, `cabestranteAutoRecuperacion`, `ganchoRemolqueSTANAG4101`), garantizando que todas las piezas de la barcaza satisfacen al menos un `SR-*`.

### Fuera de alcance
- Puertos internos con flujos tipados y dirección (`item def` + `out item` / `~Puerto`) → Bloque 3B.
- Requisitos `SR-MOV-*` y flujos de `Modelos/02_tren_rodaje.sysml` → Bloques 3C y 3D.
- Modificación de archivos ajenos o compartidos (`00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`).

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva independiente; pertenece a barcaza-chasis. -->

### Modified Capabilities
- `barcaza-chasis`: incorporar requisitos de sistema de Fase 3 (`SR-EST-01..05` basados en `SysReq`), enlaces `dependency` (`derivado de`, `refina`, `procede de`) hacia `Problema::*` y relaciones `satisfy` únicas para todas las partes de la barcaza.

## Impact

- **Archivo propio a modificar (en `opsx-apply`):** `Modelos/01_barcaza.sysml` (responsable: `@josescobedov`).
- **Requisitos contractuales relacionados (ya auditados frente a `entregables/Fase1/analisis_necesidad_UGV.md` y pliego CDTI Anexo I):** `RLT1-06` (`3500..7000 kg`), `RGEN-03`, `RGEN-10`/`RLT1-14` (`>= 3000 kg`, STANAG 4101), `RGEN-23`/`RGEN-26`, `RGEN-28`. Umbrales derivados internos (`STANAG >= 1`, `>= 50.0 kN`) explícitamente rotulados como tales.
- **Sin conflictos con requisitos existentes:** los 5 `requirement def Req*` actuales y sus `satisfy` permanecen intactos.
