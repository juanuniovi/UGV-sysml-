# uav-cenital Specification

## Purpose

Especificación estructural concisa, de interconexión interna IBD (incluyendo partes internas del dron y cable umbilical desacoplable), medidas de eficacia (MoEs), vistas propias y trazabilidad de requisitos contractuales de `SubsistemaUAVCenital` (`Modelos/07_uav_cenital.sysml`), conforme a `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (`§1.3`, `RGEN-05`, `RLT1-13 CP-09`, `ROPE-03`, `ROPE-04`, `RSW-07`, `§6` y apoyo a `RCOM-02`).

## ADDED Requirements

### Requirement: Tipado completo, partes internas del dron y cable umbilical desacoplable
El paquete `SubsistemaUAVCenital` (`Modelos/07_uav_cenital.sysml`) SHALL tipar mediante `part def` la estación de techo, el cable umbilical desacoplable, el dron con sus partes internas (`rotores`, `bateria`, `controladorVuelo`), la cámara EO/IR y la antena/relé RF, preservando los puertos de contorno conectados por `Modelos/09_sistema_ugv.sysml`.

#### Scenario: Partes internas visibles en DronAereoExploracion y cable conectado al UGV
- **WHEN** se inspecciona `UAVApoyoCenital` y `DronAereoExploracion` en `Modelos/07_uav_cenital.sysml`
- **THEN** todas las partes MUST estar tipadas explícitamente (`estacionRecargaTechoUGV : EstacionRecargaTechoUGV`, `cableUmbilical : CableUmbilicalUAV`, `dronAereoExploracion : DronAereoExploracion`, `camaraGiroestabilizadaOptica : CamaraGiroestabilizadaOptica`, `transpondedorReleRadio : TranspondedorReleRadio`) y `DronAereoExploracion` MUST contener `rotores : SistemaRotoresUAV`, `bateria : BateriaEmbarcadaUAV` y `controladorVuelo : ControladorVueloUAV`.

#### Scenario: Compatibilidad con SistemaUGVPesadoDual
- **WHEN** `Modelos/09_sistema_ugv.sysml` conecta `c_rf_uav`, `c_uav_landing` y `c_uav_power` con `uavCenital`
- **THEN** los puertos externos `landingMount : MechanicalMountPort`, `rechargePower : ElectricalPowerPort` y `rfPortRelay : RFPort` MUST permanecer intactos.

### Requirement: Interconexion IBD de potencia, datos y antena a traves del cable umbilical
`UAVApoyoCenital` SHALL cerrar las conexiones internas de anclaje mecánico, distribución eléctrica y bus de datos desde `estacionRecargaTechoUGV` hacia `dronAereoExploracion` a través de `cableUmbilical`, enlazando el dron con `camaraGiroestabilizadaOptica` y con la antena/transpondedor `transpondedorReleRadio` hasta `rfPortRelay`.

#### Scenario: Flujo de potencia y datos UGV-cable-dron-antena
- **WHEN** el dron vuela conectado mediante el cable umbilical desacoplable
- **THEN** `cableUmbilical` MUST transportar potencia eléctrica y bus de datos entre `estacionRecargaTechoUGV` y `dronAereoExploracion`, `dronAereoExploracion` MUST distribuir internamente potencia y comandos entre `bateria`, `rotores` y `controladorVuelo`, recibir vídeo de `camaraGiroestabilizadaOptica` e intercambiar datos con `transpondedorReleRadio` conectado a `rfPortRelay`.

### Requirement: Modos de Apoyo ROPE-04 con cable umbilical desacoplable
`SubsistemaUAVCenital` SHALL satisfacer de forma verificable los dos Modos de Apoyo `TELEOPERADO` (independiente del UGV) y `CAUTIVO VIRTUAL` (seguimiento al UGV) de `ROPE-04`, permitiendo operar conectado mediante cable umbilical desacoplable o desacoplarse para vuelo libre `TELEOPERADO`.

#### Scenario: Verificacion de modos ROPE-04 y cable desacoplable
- **WHEN** se evalúa `ReqModosApoyoUAV` sobre `UAVApoyoCenital`
- **THEN** MUST cumplirse `soportaModoTeleoperado == true`, `soportaModoCautivoVirtual == true`, `cableUmbilical.esDesacoplable == true` y `dronAereoExploracion.activableDesdeEquiposControl == true`.

### Requirement: Video aereo STANAG 4609 y rele de antena BLOS (RSW-07, ROPE-03, RGEN-05, RLT1-13 CP-09)
`SubsistemaUAVCenital` SHALL satisfacer con `satisfy` único y condiciones verificables (sin `require constraint { true }`) la captación de vídeo aéreo EO/IR conforme a `STANAG 4609` (`MPEG-TS` con `KLV <= 2,0 s`, `RSW-07`, `ROPE-03`) y el funcionamiento como relé/antena aérea conectado al nido de recarga `CP-09` (`RGEN-05`, `RLT1-13 CP-09`, `§1.3`, `§6`, en apoyo a `RCOM-02` sin duplicar `SubsistemaComunicaciones::ReqEnlaceBLOS`).

#### Scenario: Verificacion de video STANAG 4609 y rele/nido CP-09
- **WHEN** se evalúan `ReqVideoAereoSTANAG4609` y `ReqCableYReleAereoUAV`
- **THEN** ambos MUST comprobar los atributos de `camaraGiroestabilizadaOptica` (`formatoMPEGTS`, `incluyeKLV`, `cadenciaMaxKLVS <= 2.0`), `estacionRecargaTechoUGV` (`soportaAnclajeYRecargaCP09`), `cableUmbilical` (`transmitePotenciaYDatos`) y `transpondedorReleRadio` (`soportaReleAereoBLOS`, `soportaCOMSEC`).

### Requirement: MoEs tipados con TiposBase y presupuesto de diseno interno
`UAVApoyoCenital` SHALL declarar sus MoEs principales tipados con `TiposBase` (`masaTotalSubsistemaKg : Masa`, `autonomiaVueloLibreMin : Tiempo`, `longitudCableUmbilicalM : Longitud`, `alcanceReleAereoKm : Longitud`, `potenciaRecargaWatts : Potencia`) y verificar un presupuesto derivado de diseño interno (claramente rotulado como no fijado numéricamente en el pliego).

#### Scenario: Cotas de presupuesto interno verificables
- **WHEN** se evalúa `ReqPresupuestoDisenoUAV`
- **THEN** MUST comprobar `masaTotalSubsistemaKg <= 50.0`, `autonomiaVueloLibreMin >= 30.0`, `longitudCableUmbilicalM >= 50.0` y `alcanceReleAereoKm >= 5.0`, documentando que son cotas de diseño interno.

### Requirement: Vistas propias del UAV con partes internas visibles en 11_vistas.sysml
`Modelos/11_vistas.sysml` SHALL incluir `vistaEstructuraUAVCenital` (`GeneralView`) y `vistaConexionesUAVCenital` (`InterconnectionView`) usando nombres cualificados en `expose` sin alterar la cabecera compartida, permitiendo visualizar la estación, el cable umbilical, el dron con sus partes internas, la cámara y la antena/relé.

#### Scenario: Renderizado completo en Spec42
- **WHEN** se ejecuta `spec42 check Modelos` y el renderizado de todas las vistas
- **THEN** el modelo completo MUST arrojar 0 errores y 0 avisos y todas las vistas MUST renderizarse correctamente.
