# Proposal

## Why

Al revisar `Modelos/06_estaciones_control.sysml` en comparación con la simplificación aplicada a `Modelos/08_cargas_pago.sysml` (Issue `#30`), la descomposición interna actual (**9 bloques internos y 12 conexiones IBD**) resulta excesivamente granular para Fases 1 y 2. Para mantener coherencia de nivel de abstracción y fidelidad literal al `Anexo I §1.3`, conviene simplificar `SubsistemaEstacionesControl` al mínimo exigido por el pliego sin perder un solo requisito contractual ni un solo MoE.

## What Changes

1. **Simplificar `Modelos/06_estaciones_control.sysml` al mínimo literal del `Anexo I §1.3`**:
   - **`PuestoMandoPortable` (de 7 bloques y 8 conexiones → 3 bloques y 4 conexiones reales):**
     - `puestoOperacion : PuestoOperacionPMP` *(puesto de operación con 3 interfaces independientes, selección de vídeo 360/UAV y conmutación `RGEN-09`)*.
     - `enlaceRadioBLOS : EnlaceRadioBLOSPMP` *(subsistema auxiliar de comunicaciones BLOS)*.
     - `auxiliaresDespliegue : AuxiliaresDesplieguePMP` *(alimentación eléctrica autónoma, pérgola, mesas, sillas y baúles rugerizados)*.
     - 4 conexiones reales: `c_pmp_datos` (`puestoOperacion.dataBus` → `enlaceRadioBLOS.dataBus`), `c_pmp_rf` (`enlaceRadioBLOS.rfPort` → `rfPortBLOS`), `c_pmp_pwr_puesto` y `c_pmp_pwr_radio` (`auxiliaresDespliegue.powerOutput` → ambos bloques activos).
   - **`ConsolaPortableCPT` (de 3 bloques y 4 conexiones → caja negra con 0 subpartes internas):**
     - Se modela como bloque atómico (dispositivo tipo *tablet* con joystick y botones) con su puerto externo `rfPortLOS : RFPort`, sus MoEs y sus 2 requisitos contractuales verificables con `satisfy` único.
   - **Conservación íntegra de contratos externos y requisitos:** se preservan al 100 % `rfPortBLOS`, `rfPortLOS`, todos los MoEs y los **6 requisitos contractuales verificables** (`ReqSupervisionYModosPMP`, `ReqTeleoperacionYVideoUAVPMP`, `ReqPortabilidadYArquitecturaPMP`, `ReqConmutacionModoDeteccionPMP`, `ReqTeleoperacionYVideoUAVCPT`, `ReqConmutacionModoDeteccionCPT`) con su `satisfy` único.
2. **Ajustar las vistas propias en `Modelos/11_vistas.sysml`**:
   - Conservar `vistaEstructuraEstacionesControl` y `vistaConexionesPMP` (actualizando su `doc` a los 3 bloques / 4 conexiones).
   - Retirar `vistaConexionesCPT` al pasar `ConsolaPortableCPT` a caja negra sin conexiones internas (su enlace `rfPortLOS` ya se muestra en `vistaConexionesSoI` y `vistaConexionesComunicaciones`).
3. **Actualizar la presentación visual** en `entregables/estaciones-control/` (regenerando SVGs desde `spec42 diagram` y ajustando diapositivas).

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se simplifica la especificación estructural interna existente. -->

### Modified Capabilities
- `estaciones-control`: se modifican los requisitos internos de descomposición estructural y vistas, y se retira el requisito interno de cableado separado del selector `RGEN-09` (manteniendo intactos el requisito contractual `RGEN-09`, los 6 requisitos del pliego y todos los MoEs).

## Protección de requisitos y autorización explícita

- **Fuente primaria auditada (`docs/ROBOT_TERRESTRE_Anexo_I.pdf` §1.3 pág. 100, `ROPE-01..03`, `RPdO-01/05/06/07`, `RGEN-09`)**: ningún requisito contractual del pliego se modifica, relaja ni elimina; los 6 `requirement def` y sus 6 cláusulas `satisfy` únicas en `06_estaciones_control.sysml` permanecen idénticos.
- **Requisitos internos modificados/retirados en `openspec/specs/estaciones-control/spec.md`** *(origen: cambio archivado `2026-12-01-desarrollar-estaciones-control`)*:
  1. **MODIFIED** `Tipado completo de subpartes y conexiones internas de las estaciones de control` → pasa de 7+3 subpartes al mínimo literal §1.3 (PMP con 3 bloques y 4 conexiones; CPT caja negra sin subpartes).
  2. **REMOVED** `Conexion del selector de modo de deteccion NORMAL/SIGILOSO en PMP y CPT (RGEN-09)` → se retira la exigencia de bloque y cableado interno separado `selectorModoDeteccionSigiloso`; la trazabilidad y verificación de `RGEN-09` en ambas estaciones permanece garantizada por `ReqConmutacionModoDeteccionPMP` y `ReqConmutacionModoDeteccionCPT` y por `c_pmp_datos`.
  3. **MODIFIED** `Vistas arquitectonicas propias de SubsistemaEstacionesControl en 11_vistas.sysml` → pasa de 3 vistas a 2 (`vistaEstructuraEstacionesControl` y `vistaConexionesPMP`), retirando `vistaConexionesCPT`.
- **Autorización explícita registrada**: confirmada por `@juanuniovi` el `2026-12-03` tras revisar el impacto técnico y de trazabilidad, priorizando la simplicidad y el alineamiento literal con `Anexo I §1.3` y con `Modelos/08_cargas_pago.sysml`.

## Fuera de alcance

- No se modifican archivos compartidos (`00`, `09`, `10`, cabecera de `11_vistas.sysml`) ni archivos de otros responsables.
- No se alteran los nombres ni las condiciones de los 6 requisitos contractuales ni las métricas de `entregables/trazabilidad/` (que siguen teniendo los mismos 6 requisitos verificables con `satisfy` único).

## Impact

- `Modelos/06_estaciones_control.sysml` (simplificación estructural de 11 → 5 `part def` y de 12 → 4 conexiones IBD; 0 impacto en `09_sistema_ugv.sysml`).
- `Modelos/11_vistas.sysml` (actualización de `doc` en `vistaEstructuraEstacionesControl`/`vistaConexionesPMP` y retirada de `vistaConexionesCPT`).
- `entregables/estaciones-control/` (SVGs regenerados y presentación actualizada).
- `openspec/specs/estaciones-control/spec.md` (actualizada al archivar).
