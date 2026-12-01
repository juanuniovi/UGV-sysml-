# estaciones-control Specification

## Purpose

Especificación estructural, de interconexión interna IBD, medidas de eficacia (MoEs), vistas propias y trazabilidad de requisitos contractuales del subsistema de estaciones de control remoto (`SubsistemaEstacionesControl`, `Modelos/06_estaciones_control.sysml`): Puesto de Mando Portable (`PMP`) y Consola Portable de Teleoperación (`CPT`), conforme al Anexo I §1.3, `ROPE-01..03`, `RPdO-01/05/06/07` y `RGEN-09`.

## Requirements

### Requirement: Tipado completo de subpartes y conexiones internas de las estaciones de control
El paquete `SubsistemaEstacionesControl` (`Modelos/06_estaciones_control.sysml`) SHALL tipar mediante `part def` todas las partes internas de `PuestoMandoPortable` (sin puertos mecánicos artificiales de chasis) y simplificar `ConsolaPortableCPT` a 3 bloques tipados, preservando los puertos de contorno `rfPortBLOS` y `rfPortLOS`.

#### Scenario: Ausencia de partes sin tipar y CPT compacta de 3 bloques
- **WHEN** se inspeccionan `PuestoMandoPortable` y `ConsolaPortableCPT` en `Modelos/06_estaciones_control.sysml`
- **THEN** todas las declaraciones `part` MUST estar tipadas explícitamente (`PuestoMandoPortable` con `estacionTrabajoRugerizada : EstacionTrabajoRugerizada` sin `chassisMount`, `pantallaTactilMision : PantallaTactilMision`, `interfazGraficaLinux : InterfazGraficaLinux`, `selectorModoDeteccionSigiloso : SelectorModoDeteccion`, `terminalRadioBLOS : TerminalRadioBLOSPMP`, `pergolaYAuxiliares : PergolaYAuxiliaresDespliegue` y `grupoGeneradorAuxiliar : GrupoGeneradorAuxiliar`; y `ConsolaPortableCPT` con 3 bloques: `mandosYPantalla : MandosYPantallaCPT`, `selectorModoDeteccionSigiloso : SelectorModoDeteccion` y `radioEnlaceLOS : RadioEnlaceLOSCPT`).

#### Scenario: Compatibilidad con SistemaUGV
- **WHEN** `Modelos/09_sistema_ugv.sysml` instancia `puestoMando : PuestoMandoPortable` y `consolaCPT : ConsolaPortableCPT`
- **THEN** los puertos `rfPortBLOS : RFPort` y `rfPortLOS : RFPort` y las conexiones de mando, vídeo y RF del PMP (`c_pmp_c2`, `c_pmp_video`, `c_pmp_rf`) y de la CPT (`c_cpt_mando`, `c_cpt_video`, `c_cpt_rf`) MUST mantenerse coherentes sin romper el ensamblado del SoI.

### Requirement: Conexion del selector de modo de deteccion NORMAL/SIGILOSO en PMP y CPT (RGEN-09)
Tanto `PuestoMandoPortable` como `ConsolaPortableCPT` SHALL conectar su parte `selectorModoDeteccionSigiloso : SelectorModoDeteccion` al transceptor de enlace de mando de la estación (`terminalRadioBLOS.inModoDeteccion` en PMP y `radioEnlaceLOS.inModoDeteccion` en CPT), cerrando en IBD las conexiones reales de mando, vídeo, bus y alimentación sin enlaces mecánicos artificiales.

#### Scenario: Conexion de conmutacion sigilosa en PuestoMandoPortable
- **WHEN** se inspecciona la arquitectura interna de `PuestoMandoPortable`
- **THEN** MUST existir la conexión `c_pmp_modo_sigiloso` entre `selectorModoDeteccionSigiloso.outComandoModoDeteccion` y `terminalRadioBLOS.inModoDeteccion`, junto con el bus de datos (`estacionTrabajoRugerizada` → `interfazGraficaLinux`) y la alimentación eléctrica (`grupoGeneradorAuxiliar` → `estacionTrabajoRugerizada`, `pantallaTactilMision` y `terminalRadioBLOS`), sin ningún puerto `chassisMount` ni conexión mecánica artificial con `pergolaYAuxiliares`.

#### Scenario: Conexion de conmutacion sigilosa en ConsolaPortableCPT
- **WHEN** se inspecciona la arquitectura interna de `ConsolaPortableCPT`
- **THEN** MUST existir las 4 conexiones directas: `c_cpt_mando` (`mandosYPantalla.outComandos` → `radioEnlaceLOS.inComandos`), `c_cpt_modo_sigiloso` (`selectorModoDeteccionSigiloso.outComandoModoDeteccion` → `radioEnlaceLOS.inModoDeteccion`), `c_cpt_video` (`radioEnlaceLOS.outVideo` → `mandosYPantalla.inVideo`) y `c_cpt_rf` (`radioEnlaceLOS.rfPort` → `rfPortLOS`).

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
`Modelos/11_vistas.sysml` SHALL incorporar las vistas propias `vistaEstructuraEstacionesControl` (`GeneralView`), `vistaConexionesPMP` (`InterconnectionView`) y `vistaConexionesCPT` (`InterconnectionView`) utilizando nombres cualificados en `expose` (`SubsistemaEstacionesControl::...`), sin modificar la cabecera compartida de `import` ni alterar las vistas existentes.

#### Scenario: Declaracion y renderizado de vistas de estaciones de control
- **WHEN** se valida el modelo completo con Spec42 (`spec42 check Modelos` y renderizado de todas las vistas)
- **THEN** las vistas `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y `vistaConexionesCPT` MUST renderizarse con 0 errores y 0 avisos junto al resto de vistas del proyecto.
