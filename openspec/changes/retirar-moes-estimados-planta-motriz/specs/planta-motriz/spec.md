# Spec Delta

## ADDED Requirements

### Requirement: MoEs de la planta motriz sin umbral estimado
`PlantaMotrizHibrida` SHALL declarar las medidas de efectividad `masaSubsistemaKg : Masa`, `capacidadDepositoL : Real`, `potenciaGeneracionKW : Potencia`, `potenciaDescargaBateriaKW : Potencia` y `capacidadBateriaKWh : Energia` sin umbral estimado. El paquete MUST NOT definir requisitos con umbrales que no procedan del pliego mientras no exista un dimensionado que los justifique.

#### Scenario: Sin requisitos estimados
- **WHEN** se buscan `ReqMasaPlantaMotriz`, `ReqCapacidadBateria`, `ReqCapacidadDeposito`, `ReqPotenciaGeneracion` y `ReqPotenciaDescargaBateria` en `Modelos/*.sysml`
- **THEN** no MUST aparecer ninguna definición ni `satisfy`.

#### Scenario: Medidas conservadas
- **WHEN** se inspecciona `PlantaMotrizHibrida`
- **THEN** MUST seguir declarando los cinco atributos con sus tipos de `TiposBase` (o `Real` para el depósito), sin ninguna restricción que los acote.

#### Scenario: Requisitos del pliego intactos
- **WHEN** se comparan con `main` los requisitos `ReqPotenciaMinimaPlataforma` (`RLT1-09`), `ReqExportacionEnergia` (`RGEN-19`), `ReqRecargaBaterias` (`RGEN-12`) y `ReqMovilidadHibridaEnchufable` (`RGEN-18`)
- **THEN** su `doc`, su restricción y su `satisfy` MUST seguir sin cambios.

#### Scenario: Partes internas sin dimensionado
- **WHEN** se inspeccionan las ocho `part def` internas de la planta
- **THEN** MUST seguir sin atributos de dimensionado; las medidas MUST estar solo en `PlantaMotrizHibrida`.

## REMOVED Requirements

### Requirement: MoEs y requisitos derivados de la planta motriz
**Reason**: Los cinco umbrales (masa ≤ 2500 kg, batería ≥ 100 kWh, depósito ≥ 200 L, generación ≥ 150 kW, descarga ≥ 140 kW) eran estimaciones de partida, no datos del pliego. César Bobes, responsable del archivo, autorizó retirarlos de forma explícita el 2026-12-03.
**Migration**: Lo sustituye «MoEs de la planta motriz sin umbral estimado», que conserva los atributos. Las cláusulas del pliego que motivaban los derivados siguen cubiertas en su nivel (`RLT1-09` y `RGEN-19` en la planta; `RGEN-14`, `RGEN-15` y `RLT1-08` en `PlataformaUGV`).
