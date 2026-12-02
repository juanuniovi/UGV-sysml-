# Proposal

## Why

Para completar el **[Issue #30](https://github.com/juanuniovi/UGV-sysml-/issues/30)** (`@juanuniovi`) y cerrar las Fases 1 y 2 en `Modelos/08_cargas_pago.sysml` (`SubsistemaCargasPago`) con **simplicidad máxima y fidelidad estricta al pliego**, es necesario resolver cuatro puntos:

- `ReqMasaMaximaModulo` (derivado de `RLT1-07`) carece de cláusula `satisfy` en `CargaPagoModular`.
- Los 3 módulos (`Modulo_ISTAR`, `Modulo_Logistico` y `Modulo_MEDEVAC`) arrastraban de la maqueta inicial 7 subpartes sin tipar que en su mayoría no están exigidas por el pliego (como «2 camillas amortiguadas», «cabina climatizada» o «equipo de monitorización vital»).
- Faltan requisitos verificables con `satisfy` para interfaz normalizada e intercambiabilidad (`RGEN-28`) y asignación a Puntos de Interfaz 2 y 3 (`RLT1-13`), así como MoEs por módulo.
- Falta una vista propia en `Modelos/11_vistas.sysml` y una presentación visual en `entregables/`.

## What Changes

1. **Base `CargaPagoModular` y satisfacción única (`Modelos/08_cargas_pago.sysml`)**:
   - Preservar verbatim `ReqMasaMaximaModulo` (`<= 2000.0 kg`, derivado de `RLT1-07`) y añadir su `satisfy` único en `CargaPagoModular`.
   - Incorporar MoEs comunes (`potenciaNominalWatts`, `tiempoIntercambioMin`), atributos verificables (`puntoInterfazAsignado`, `identificadorCP`, `interfazNormalizadaRGEN28`, `esIntercambiable`) y 2 requisitos nuevos sin `{ true }` satisfechos en `CargaPagoModular`: `ReqInterfazNormalizadaCargaPago` (`RGEN-28`) y `ReqCompatibilidadPuntoInterfazSuperior` (`RLT1-13`).
2. **Arquitectura caja negra fiel al pliego en los 3 módulos (4 bloques en total, 0 subpartes no exigidas)**:
   - Retirar las 7 subpartes sin tipar heredadas de la maqueta inicial (no exigidas por `RLT1-13` en Fase 1–2), dejando `Modulo_ISTAR` (`CP-05` `[OPCIONAL]`, PI-2), `Modulo_Logistico` (`CP-07` `[OPCIONAL]`, PI-3, pasivo `0` W) y `Modulo_MEDEVAC` (`CP-08` `[OPCIONAL]`, PI-3) como especializaciones limpias de `CargaPagoModular` con sus MoEs específicos y `doc` alineado literalmente al pliego.
3. **Vista propia de `@juanuniovi` en `Modelos/11_vistas.sysml`** *(sin tocar cabecera ni las 17 vistas previas)*:
   - Añadir `vistaEstructuraCargasPago` (`GeneralView`, `expose SubsistemaCargasPago::*;`). La interconexión externa de `cargaPagoMision` con `barcaza`, `plantaMotriz` y `control` ya queda cubierta por `vistaConexionesSoI`.
4. **Presentación visual en `entregables/cargas-pago/`** (SVGs de `spec42 diagram` + fotografías reales de referencia de ISTAR, Logístico y MEDEVAC) y actualización de `docs/plan_cierre_fases_1_2.md`.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se amplía de forma estrictamente aditiva la especificación existente. -->

### Modified Capabilities
- `cargas-pago-modulares`: Se amplía aditivamente (sin modificar ni eliminar requisitos vigentes) con `satisfy` de `ReqMasaMaximaModulo`, depuración caja negra fiel al pliego de los 3 módulos, requisitos verificables `RGEN-28` y `RLT1-13`, MoEs por módulo y vista propia en `Modelos/11_vistas.sysml`.

## Auditoría contra el pliego oficial y protección de requisitos

- **Fuentes primarias auditadas (`docs/ROBOT_TERRESTRE_Anexo_I.pdf`)**: §3.1 `RGEN-28` y `RGEN-29`, §3.2.1 `RLT1-07` (`>= 2000 kg`), §3.2.2 `RLT1-13` (PI-2: `CP-05` `[OPCIONAL]` «módulo optrónico sobre mástil retráctil»; PI-3: `CP-07` `[OPCIONAL]` «equipos, materiales y víveres» y `CP-08` `[OPCIONAL]` «acople de camillas o de células medicalizadas»).
- **Hallazgo de revisión (`@juanuniovi`):** el pliego no exige subcomponentes internos detallados (como 2 camillas amortiguadas o monitorización vital) para `CP-07`/`CP-08` en Fases 1–2; mantener los 3 módulos como caja negra sobre `CargaPagoModular` evita sobre-especificar diseño prematuro.
- **Protección de requisitos existentes:** `ReqMasaMaximaModulo` y la cabecera (`RGEN-28, RLT1-13`, sin `RLT1-12` ni `RLT1-14`) se conservan intactos según `openspec/specs/cargas-pago-modulares/spec.md`. No se duplica `ReqEstabilidadPuntosInterfaz` (`RGEN-29`), ya satisfecho en `Modelos/09_sistema_ugv.sysml`.

## Fuera de alcance

- No se modifican archivos compartidos (`00`, `09`, `10` ni la cabecera de `11_vistas.sysml`) ni archivos de otros responsables.
- Las cargas adicionales de `RLT1-13` (`CP-04`, `CP-09`, `CP-10`), `RLT1-12`/`RLT1-14` y el desglose interno de Fase 3 quedan fuera de este cambio.

## Impact

- `Modelos/08_cargas_pago.sysml`
- `Modelos/11_vistas.sysml` (+1 vista propia `vistaEstructuraCargasPago`; total 18 vistas)
- `docs/plan_cierre_fases_1_2.md`
- `entregables/cargas-pago/` (presentación visual HTML + SVGs de Spec42 + fotos reales de referencia)
- `openspec/specs/cargas-pago-modulares/spec.md` (ampliación aditiva al archivar)
