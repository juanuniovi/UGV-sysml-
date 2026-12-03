# estaciones-control Specification

## Purpose

Especificación estructural, de interconexión interna IBD, medidas de eficacia (MoEs), vistas propias y trazabilidad de requisitos contractuales del subsistema de estaciones de control remoto (`SubsistemaEstacionesControl`, `Modelos/06_estaciones_control.sysml`): Puesto de Mando Portable (`PMP`) y Consola Portable de Teleoperación (`CPT`), conforme al Anexo I §1.3, `ROPE-01..03`, `RPdO-01/05/06/07` y `RGEN-09`.

## Requirements

### Requirement: Requisitos contractuales verificables con satisfaccion unica en SubsistemaEstacionesControl
`SubsistemaEstacionesControl` SHALL definir y satisfacer en un único nivel jerárquico (sin `require constraint { true }` ni duplicados con otros paquetes) los requisitos contractuales verificables de PMP y CPT trazables a `Anexo I §1.3`, `ROPE-01..03`, `RPdO-01/05/06/07` y `RGEN-09`.

#### Scenario: Verificabilidad de requisitos del PMP
- **WHEN** se inspeccionan los requisitos cuyo `subject` es `PuestoMandoPortable`
- **THEN** `ReqSupervisionYModosPMP` (`ROPE-01`, `RPdO-01`) MUST comprobar los tres modos operativos (planificación fuera de línea, teleoperación y supervisión autónoma), `ReqTeleoperacionYVideoUAVPMP` (`ROPE-02`, `ROPE-03`, `RPdO-07`) MUST comprobar control directo, cargas útiles, vídeo del UAV de Apoyo y selección flexible de imágenes, `ReqPortabilidadYArquitecturaPMP` (`Anexo I §1.3`, `RPdO-01/05/06`) MUST comprobar embarcabilidad en vehículo/shelter, transporte en baúles rugerizados, `numInterfacesIndependientes == 3` con conducción y misión operados por un individuo y presencia de pérgola/mesas/sillas, y `ReqConmutacionModoDeteccionPMP` (`RGEN-09`) MUST comprobar la conmutación `NORMAL`/`SIGILOSO` en todos los modos operativos.

#### Scenario: Verificabilidad de requisitos de la CPT
- **WHEN** se inspeccionan los requisitos cuyo `subject` es `ConsolaPortableCPT`
- **THEN** `ReqTeleoperacionYVideoUAVCPT` (`Anexo I §1.3`, `ROPE-02`, `ROPE-03`) MUST comprobar operación independiente del PMP, control directo de vehículo/cargas y visualización de vídeo del UAV de Apoyo, y `ReqConmutacionModoDeteccionCPT` (`RGEN-09`) MUST comprobar la conmutación `NORMAL`/`SIGILOSO` en todos los modos operativos.

#### Scenario: Satisfaccion unica y ausencia de RGEN-04 duplicado
- **WHEN** se buscan todas las cláusulas `satisfy` en `Modelos/*.sysml`
- **THEN** los 6 requisitos de `SubsistemaEstacionesControl` MUST aparecer satisfechos exactamente una vez dentro de su estación correspondiente, ninguno MUST emplear `require constraint { true }`, y `RGEN-04` (concepción nativa no tripulada del vehículo) MUST permanecer satisfecho únicamente en `SistemaUGV::ReqConcepcionNativaNoTripulada`.

### Requirement: Medidas de Eficacia (MoEs) de operacion remota tipadas con TiposBase
`PuestoMandoPortable`, `ConsolaPortableCPT` y sus subpartes SHALL declarar atributos cuantitativos de operación remota (MoEs) tipados con magnitudes de `TiposBase` (`Masa`, `Potencia`, `Tiempo`, `Longitud`), sin atribuir umbrales numéricos inventados al pliego oficial.

#### Scenario: MoEs declarados en PMP y CPT
- **WHEN** se inspeccionan los atributos de `PuestoMandoPortable` y `ConsolaPortableCPT`
- **THEN** `PuestoMandoPortable` MUST exponer `masaTotalPMPKg : Masa`, `potenciaConsumoTotalWatts : Potencia`, `tiempoDesplieguePMPMin : Tiempo`, `autonomiaElectricaPMPHoras : Tiempo`, `alcanceOperacionBLOSKm : Longitud` y `latenciaMandoVideoMs : Tiempo`; y `ConsolaPortableCPT` MUST exponer `masaTotalCPTKg : Masa`, `potenciaConsumoTotalWatts : Potencia`, `autonomiaBateriaCPTHoras : Tiempo`, `alcanceOperacionLOSMetros : Longitud` y `latenciaMandoVideoMs : Tiempo`.

### Requirement: Vistas arquitectonicas propias de SubsistemaEstacionesControl en 11_vistas.sysml
`Modelos/11_vistas.sysml` SHALL mantener las 2 vistas propias `vistaEstructuraEstacionesControl` (`GeneralView`) y `vistaConexionesPMP` (`InterconnectionView`) con `expose` cualificado (`SubsistemaEstacionesControl::...`), sin modificar la cabecera compartida ni el resto de vistas existentes.

#### Scenario: Declaracion y renderizado de vistas de estaciones de control
- **WHEN** se valida el modelo completo con Spec42 (`spec42 check Modelos` y `spec42 diagram Modelos --view <vista>`)
- **THEN** `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y el 100 % del resto de vistas del repositorio MUST renderizarse con 0 errores y 0 avisos, sin existir una vista IBD vacía para `ConsolaPortableCPT`.

### Requirement: Arquitectura minima literal del Anexo I §1.3 en SubsistemaEstacionesControl
El paquete `SubsistemaEstacionesControl` (`Modelos/06_estaciones_control.sysml`) SHALL modelar el mínimo literal del `Anexo I §1.3` sin partes sin tipar: `PuestoMandoPortable` con 3 bloques tipados (`PuestoOperacionPMP`, `EnlaceRadioBLOSPMP`, `AuxiliaresDesplieguePMP`) y 4 conexiones reales, y `ConsolaPortableCPT` como caja negra sin subpartes internas, preservando `rfPortBLOS` y `rfPortLOS`.

#### Scenario: Arquitectura minima literal del Anexo I §1.3
- **WHEN** se inspeccionan `PuestoMandoPortable` y `ConsolaPortableCPT` en `Modelos/06_estaciones_control.sysml`
- **THEN** `PuestoMandoPortable` MUST declarar exactamente 3 partes tipadas (`puestoOperacion : PuestoOperacionPMP`, `enlaceRadioBLOS : EnlaceRadioBLOSPMP`, `auxiliaresDespliegue : AuxiliaresDesplieguePMP`) conectadas mediante 4 enlaces reales (`c_pmp_datos`, `c_pmp_rf`, `c_pmp_pwr_puesto`, `c_pmp_pwr_radio`), y `ConsolaPortableCPT` MUST modelarse como caja negra con 0 subpartes internas.

#### Scenario: Compatibilidad con SistemaUGV
- **WHEN** `Modelos/09_sistema_ugv.sysml` instancia `puestoMando : PuestoMandoPortable` y `consolaCPT : ConsolaPortableCPT`
- **THEN** los puertos externos `rfPortBLOS : RFPort` y `rfPortLOS : RFPort` MUST permanecer intactos sin romper el ensamblado del SoI ni las vistas `vistaConexionesSoI` y `vistaConexionesComunicaciones`.
