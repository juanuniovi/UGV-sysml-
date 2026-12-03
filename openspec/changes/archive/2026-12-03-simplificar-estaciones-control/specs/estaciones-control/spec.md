## ADDED Requirements

### Requirement: Arquitectura minima literal del Anexo I §1.3 en SubsistemaEstacionesControl
El paquete `SubsistemaEstacionesControl` (`Modelos/06_estaciones_control.sysml`) SHALL modelar el mínimo literal del `Anexo I §1.3` sin partes sin tipar: `PuestoMandoPortable` con 3 bloques tipados (`PuestoOperacionPMP`, `EnlaceRadioBLOSPMP`, `AuxiliaresDesplieguePMP`) y 4 conexiones reales, y `ConsolaPortableCPT` como caja negra sin subpartes internas, preservando `rfPortBLOS` y `rfPortLOS`.

#### Scenario: Arquitectura minima literal del Anexo I §1.3
- **WHEN** se inspeccionan `PuestoMandoPortable` y `ConsolaPortableCPT` en `Modelos/06_estaciones_control.sysml`
- **THEN** `PuestoMandoPortable` MUST declarar exactamente 3 partes tipadas (`puestoOperacion : PuestoOperacionPMP`, `enlaceRadioBLOS : EnlaceRadioBLOSPMP`, `auxiliaresDespliegue : AuxiliaresDesplieguePMP`) conectadas mediante 4 enlaces reales (`c_pmp_datos`, `c_pmp_rf`, `c_pmp_pwr_puesto`, `c_pmp_pwr_radio`), y `ConsolaPortableCPT` MUST modelarse como caja negra con 0 subpartes internas.

#### Scenario: Compatibilidad con SistemaUGV
- **WHEN** `Modelos/09_sistema_ugv.sysml` instancia `puestoMando : PuestoMandoPortable` y `consolaCPT : ConsolaPortableCPT`
- **THEN** los puertos externos `rfPortBLOS : RFPort` y `rfPortLOS : RFPort` MUST permanecer intactos sin romper el ensamblado del SoI ni las vistas `vistaConexionesSoI` y `vistaConexionesComunicaciones`.

## MODIFIED Requirements

### Requirement: Vistas arquitectonicas propias de SubsistemaEstacionesControl en 11_vistas.sysml
`Modelos/11_vistas.sysml` SHALL mantener las 2 vistas propias `vistaEstructuraEstacionesControl` (`GeneralView`) y `vistaConexionesPMP` (`InterconnectionView`) con `expose` cualificado (`SubsistemaEstacionesControl::...`), sin modificar la cabecera compartida ni el resto de vistas existentes.

#### Scenario: Declaracion y renderizado de vistas de estaciones de control
- **WHEN** se valida el modelo completo con Spec42 (`spec42 check Modelos` y `spec42 diagram Modelos --view <vista>`)
- **THEN** `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y el 100 % del resto de vistas del repositorio MUST renderizarse con 0 errores y 0 avisos, sin existir una vista IBD vacía para `ConsolaPortableCPT`.

## REMOVED Requirements

### Requirement: Tipado completo de subpartes y conexiones internas de las estaciones de control
**Reason**: Simplificación estructural autorizada por `@juanuniovi` (`2026-12-03`) para sustituir la descomposición detallada de 7+3 subpartes por el mínimo literal del `Anexo I §1.3` (PMP con 3 bloques y CPT caja negra), alineado con `Modelos/08_cargas_pago.sysml`.
**Migration**: Reemplazado por `Arquitectura minima literal del Anexo I §1.3 en SubsistemaEstacionesControl`.

### Requirement: Conexion del selector de modo de deteccion NORMAL/SIGILOSO en PMP y CPT (RGEN-09)
**Reason**: Simplificación estructural autorizada por `@juanuniovi` (`2026-12-03`) para alinear `06_estaciones_control.sysml` al nivel de abstracción mínimo del `Anexo I §1.3` (PMP con 3 bloques y CPT caja negra), evitando bloques y cableado interno prematuro de Fase 3.
**Migration**: La conmutación `NORMAL`/`SIGILOSO` desde PMP y CPT (`RGEN-09`) permanece formalizada y verificada en `ReqConmutacionModoDeteccionPMP` y `ReqConmutacionModoDeteccionCPT` (satisfechos en sus respectivas estaciones) y fluye lógicamente por `c_pmp_datos` y los enlaces RF externos (`rfPortBLOS`, `rfPortLOS`).
