# Spec Delta: sistema-ugv-requisitos-generales

## MODIFIED Requirements

### Requirement: Autonomia energetica global e hibrida silenciosa a nivel plataforma
La plataforma UGV (`PlataformaUGV`) SHALL garantizar una autonomía operativa total de al menos 8 horas o 400 km (`RGEN-14`) y una autonomía en modo puramente eléctrico (sigiloso, con firma térmica y acústica reducida) de al menos 2 horas o 100 km (`RGEN-15`), modelando la disyunción literal «o» (`or`) del pliego oficial (modificación autorizada por `@juanuniovi` el `2026-12-01`).

#### Scenario: Autonomia total en mision combinada
- **WHEN** el UGV opera utilizando su sistema de propulsión híbrido completo
- **THEN** la plataforma MUST satisfacer `autonomiaTotalHoras >= 8.0 or autonomiaTotalKm >= 400.0` (`RGEN-14`).

#### Scenario: Autonomia en modo puramente electrico sigiloso
- **WHEN** el UGV opera exclusivamente con tracción eléctrica y baterías sin motor de combustión (`RGEN-13`, `RGEN-15`)
- **THEN** la plataforma MUST satisfacer `autonomiaElectricaHoras >= 2.0 or autonomiaElectricaKm >= 100.0` (`RGEN-15`).

### Requirement: Condiciones generales de concepcion nativa, resistencia ambiental, estiba y estabilidad
El sistema UGV (`SistemaUGVPesadoDual` y `PlataformaUGV`) SHALL cumplir las condiciones generales del Anexo I mediante restricciones verificables sobre atributos tipados (sustituyendo `{ true }`, autorizado por `@juanuniovi` el `2026-12-01`): concepción nativa no tripulada gobernada desde el PMP (`RGEN-01`, `RGEN-04`), resistencia ambiental hasta `−30 °C` (`RGEN-06`, §6), estiba STANAG 3400 y UNE-EN 12195 (`RGEN-24`, `RGEN-25`), y estabilidad en puntos de interfaz (`RGEN-28`, `RGEN-29`).

#### Scenario: Concepcion nativa sin habitaculo de tripulacion y gobierno remoto
- **WHEN** se verifica la arquitectura del sistema de interés (`SistemaUGVPesadoDual`) y de la plataforma (`PlataformaUGV`)
- **THEN** `ReqConcepcionNativaNoTripulada` MUST exigir `soi.esNativoNoTripulado and soi.gobiernoRemotoPMP` (`RGEN-01`, `RGEN-04`) satisfecho formalmente por `SistemaUGVPesadoDual`.

#### Scenario: Resistencia ambiental, estiba normativa y estabilidad en puntos de interfaz
- **WHEN** se inspecciona la trazabilidad de requisitos generales de `PlataformaUGV` en la vista `VistasUGV::vistaRequisitos`
- **THEN** `PlataformaUGV` MUST satisfacer formalmente `ReqResistenciaAmbiental` (`resistenteAgentesAmbientales and tempMinOperacionC <= -30.0`), `ReqEstibaTransporteEstrategico` (`estibaAereaSTANAG3400 and estibaTerrestreUNE12195`) y `ReqEstabilidadPuntosInterfaz` (`estabilidadPreservadaConYSinCarga`).
