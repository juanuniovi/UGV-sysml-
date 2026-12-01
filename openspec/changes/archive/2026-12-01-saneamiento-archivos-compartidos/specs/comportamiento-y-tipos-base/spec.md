# Spec Delta: comportamiento-y-tipos-base

## Purpose
Formalizar las magnitudes físicas comunes de `Modelos/00_tipos_base.sysml` (`TiposBase`) y la separación ortogonal de los modos operativos, de detección, de propulsión y de aseguramiento de comunicaciones en `Modelos/10_comportamiento.sysml` (`ComportamientoUGV`) conforme al Anexo I (`ROPE-01`, `ROPE-07`, `RGEN-09`, `RGEN-13`, `RCOM-03`, `RPVyA-01`).

## ADDED Requirements

### Requirement: Magnitudes físicas comunes retrocompatibles en TiposBase
`Modelos/00_tipos_base.sysml` (`package TiposBase`) SHALL definir las magnitudes físicas `Masa`, `Potencia`, `Tension`, `Velocidad`, `Longitud`, `Energia`, `Fuerza`, `Tiempo`, `Temperatura` y `Porcentaje` especializando `Real`, preservando intactos los puertos genéricos existentes (`MechanicalMountPort`, `ElectricalPowerPort`, `DataBusPort`, `RFPort`).

#### Scenario: Disponibilidad de nuevas magnitudes sin romper subsistemas
- **WHEN** cualquier subsistema importa `TiposBase::*`
- **THEN** dispone de `Energia`, `Fuerza`, `Tiempo`, `Temperatura` y `Porcentaje` además de las 5 magnitudes previas, y todas las conexiones existentes sobre los 4 puertos genéricos permanecen intactas

### Requirement: Modos operativos del ciclo de misión en ComportamientoUGV
`ComportamientoUGV::ModosOperacionUGVStateMachine` SHALL modelar los estados operativos oficiales del pliego (`Apagado`, `ModoFueraDeLinea`, `ModoTeleoperado` y `ModoAutonomo`) con sus transiciones del ciclo de misión (`ROPE-01`, `ROPE-07`), manteniendo el nombre de la máquina para preservar la vista `VistasUGV::vistaModosOperacion`.

#### Scenario: Ciclo de misión completo con modo Fuera de Línea
- **WHEN** se inspecciona `ComportamientoUGV::ModosOperacionUGVStateMachine`
- **THEN** el estado inicial es `Apagado`, transita a `ModoFueraDeLinea` (planeamiento, chequeos, mantenimiento y transporte, `ROPE-01.c`/`ROPE-07`) y desde ahí permite operar y conmutar entre `ModoTeleoperado` y `ModoAutonomo`

### Requirement: Separación ortogonal de detección, propulsión y aseguramiento de comunicaciones
`package ComportamientoUGV` SHALL modelar como máquinas de estados independientes y ortogonales a los modos operativos: `ModoDeteccionStateMachine` (`NORMAL` / `SIGILOSO`, `RGEN-09`), `ModoPropulsionStateMachine` (`HIBRIDO` / `ELECTRICO_SIGILOSO`, `RGEN-11`, `RGEN-13`) y `ModoAseguramientoCommsStateMachine` (`NORMAL` / `DEGRADADO`, `RCOM-03`, `RCOM-04`), conforme a `RPVyA-01`.

#### Scenario: Independencia entre sigilo electromagnético y propulsión eléctrica
- **WHEN** se revisan las máquinas de estados de `Modelos/10_comportamiento.sysml`
- **THEN** el modo de detección `SIGILOSO` (`RGEN-09`, apagado de sensores radiantes), el modo de propulsión `ELECTRICO_SIGILOSO` (`RGEN-13`, solo baterías) y el estado de comunicaciones `DEGRADADO` (`RCOM-03/04`) aparecen como máquinas separadas y no mezcladas en un único estado
