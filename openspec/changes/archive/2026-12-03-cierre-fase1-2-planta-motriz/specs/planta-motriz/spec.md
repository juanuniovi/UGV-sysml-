# Spec Delta

## ADDED Requirements

### Requirement: Exportación de energía verificable y opcional
`ReqExportacionEnergia` SHALL rotularse `[OPCIONAL]` (`RGEN-19`) y SHALL exigir `planta.potenciaExportacionKW >= 120.0`. `PlantaMotrizHibrida` SHALL declarar el atributo `potenciaExportacionKW : Potencia` y SHALL satisfacer `ReqExportacionEnergia` y `ReqPotenciaMinimaPlataforma` (`RLT1-09`).

#### Scenario: Restricción verificable
- **WHEN** se inspecciona `ReqExportacionEnergia`
- **THEN** su `doc` MUST empezar por `[OPCIONAL]` y su restricción MUST ser `planta.potenciaExportacionKW >= 120.0`, no `true`.

#### Scenario: Satisfacción única
- **WHEN** se buscan los `satisfy` de `ReqExportacionEnergia` y `ReqPotenciaMinimaPlataforma` en `Modelos/*.sysml`
- **THEN** cada uno MUST aparecer una sola vez, en `PlantaMotrizHibrida`.

### Requirement: Recarga de baterías por motor y frenada
La planta SHALL incluir `ReqRecargaBaterias` (`RGEN-12`), que exige `planta.recargaPorMotorCombustion and planta.recargaPorFrenadaRegenerativa`, satisfecho por `PlantaMotrizHibrida`.

#### Scenario: Caminos de recarga trazables
- **WHEN** se inspecciona la vista de interconexión de la planta motriz
- **THEN** MUST poder trazarse la recarga generador → distribución → baterías y la regeneración `powerOutputTraction` → distribución → baterías.

### Requirement: Movilidad híbrida enchufable opcional
La planta SHALL incluir `ReqMovilidadHibridaEnchufable` (`[OPCIONAL]`, `RGEN-18`), satisfecho por `PlantaMotrizHibrida`, y SHALL exponer el puerto de contorno `powerInputRecargaExterna` enlazado con `distribucionPotencia.entradaRecargaExterna`.

#### Scenario: Recarga desde un punto externo
- **WHEN** el UGV se enchufa a un punto de recarga
- **THEN** el modelo MUST permitir trazar el camino `powerInputRecargaExterna` → unidad de distribución → baterías.

### Requirement: Boca de repostaje de combustible
`DepositoCombustible` SHALL tener el puerto `bocaRepostaje : ~PuertoCombustible`, y `PlantaMotrizHibrida` SHALL exponer el puerto de contorno `fuelRefillInlet : ~PuertoCombustible` enlazado con él.

#### Scenario: Repostaje desde el exterior
- **WHEN** se inspecciona la vista de interconexión de la planta motriz
- **THEN** MUST verse `fuelRefillInlet` enlazado con `depositoCombustible.bocaRepostaje`.

### Requirement: MoEs y requisitos derivados de la planta motriz
`PlantaMotrizHibrida` SHALL declarar `masaSubsistemaKg : Masa`, `capacidadDepositoL : Real`, `potenciaGeneracionKW : Potencia`, `potenciaDescargaBateriaKW : Potencia` y `capacidadBateriaKWh : Energia`, y SHALL satisfacer cinco requisitos derivados de diseño interno: masa ≤ 2500 kg, batería ≥ 100 kWh, depósito ≥ 200 L, generación ≥ 150 kW y descarga de batería ≥ 140 kW.

#### Scenario: Rotulado de requisitos derivados
- **WHEN** se inspecciona el `doc` de cada requisito derivado
- **THEN** MUST rotularse como «Requisito derivado de diseño interno», citar la cláusula del pliego que lo motiva y no atribuirse a ella.

#### Scenario: Partes internas sin dimensionado
- **WHEN** se inspeccionan las ocho `part def` internas de la planta
- **THEN** MUST seguir sin atributos de dimensionado; los nuevos atributos MUST estar solo en `PlantaMotrizHibrida`.

### Requirement: Flujo funcional del PMS
El paquete SHALL definir `action def GenerarYGestionarEnergia`, alineada con `Problema::Func_GenerarYGestionarEnergia`, con acciones para el modo híbrido normal, el modo puramente eléctrico (`RGEN-13`), la regeneración en frenada (`RGEN-12`), la exportación (`RGEN-19`) y la recarga externa (`RGEN-18`), y `PlantaMotrizHibrida` SHALL ejecutarla con `perform action`.

#### Scenario: Asignación funcional
- **WHEN** se inspecciona `PlantaMotrizHibrida`
- **THEN** MUST contener `perform action gestionarEnergia : GenerarYGestionarEnergia` con las cinco acciones.

## MODIFIED Requirements

### Requirement: Preservación de requisitos y contorno existentes
El cambio SHALL conservar intactos los puertos de contorno existentes de `PlantaMotrizHibrida` y la restricción de `ReqPotenciaMinimaPlataforma` (`RLT1-09`, `>= 140.0`). Por autorización expresa del autor (2026-12-03, Issue #25), `ReqExportacionEnergia` (`RGEN-19`) pasa de `{ true }` a `planta.potenciaExportacionKW >= 120.0` con el rótulo `[OPCIONAL]`, y `capacidadBateriaKWh` pasa de `Real` a `Energia`.

#### Scenario: Validación sin regresiones
- **WHEN** se ejecuta `spec42 check Modelos` tras el cambio
- **THEN** el resultado MUST ser 0 errores y 0 avisos.

#### Scenario: Contorno existente intacto
- **WHEN** se comparan los puertos de contorno con los de `main`
- **THEN** `chassisMount`, `powerOutputTraction`, `powerOutputAvionics`, `powerOutputPayload`, `powerOutputAuxiliar` y `controlBus` y sus enlaces MUST seguir sin cambios.
