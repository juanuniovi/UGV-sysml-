# planta-motriz Specification

## Purpose
Especificar la arquitectura estructural de la planta motriz híbrida del UGV (Issue #4): sus bloques principales, los flujos internos de combustible, potencia mecánica, potencia eléctrica y datos de gestión, y las vistas que permiten inspeccionarla, como base para el dimensionado posterior de cada componente.

## Requirements

### Requirement: Bloques generales de la planta motriz híbrida
El bloque `PlantaMotrizHibrida` SHALL componerse de partes tipadas para cada función general: depósito de combustible, motor de combustión de biocombustible (`RGEN-11`), generador eléctrico, pack de baterías de tracción (`RGEN-13`), unidad de distribución de potencia, convertidor de baja tensión, gestión de energía (PMS) y módulo de exportación de potencia (`RGEN-19`).

#### Scenario: Partes tipadas en la planta motriz
- **WHEN** se inspecciona `PlantaMotrizHibrida` en la vista de estructura
- **THEN** cada una de las ocho partes generales MUST estar tipada con su propia `part def` del paquete `SubsistemaPlantaMotriz` y ninguna parte MUST quedar sin tipo.

#### Scenario: Sin dimensionado en esta fase
- **WHEN** se inspeccionan las nuevas `part def` de la planta motriz
- **THEN** solo MUST contener documentación y puertos, sin atributos de dimensionado, que se definirán en una fase posterior.

### Requirement: Arquitectura híbrida serie sin motores de tracción propios
La planta motriz SHALL entregar la potencia de tracción exclusivamente en forma eléctrica por `powerOutputTraction`, y SHALL NOT contener motores eléctricos de tracción, que pertenecen al tren de rodaje (`RLT1-01`, `RLT1-04`). El motor de combustión SHALL accionar únicamente el generador.

#### Scenario: Motor de combustión acoplado solo al generador
- **WHEN** se inspecciona la vista de interconexión de la planta motriz
- **THEN** la salida mecánica del motor de combustión MUST conectarse únicamente con la entrada mecánica del generador eléctrico.

#### Scenario: Tracción en el tren de rodaje
- **WHEN** se busca la parte `motoresElectricosTraccion` en `PlantaMotrizHibrida`
- **THEN** la parte MUST NOT existir y la potencia de tracción MUST salir por `powerOutputTraction` hacia `rodaje.powerInput`.

### Requirement: Flujo interno de energía de la planta motriz
`PlantaMotrizHibrida` SHALL declarar conexiones internas que lleven el combustible del depósito al motor, la potencia eléctrica del generador a la unidad de distribución, un intercambio bidireccional de potencia entre baterías y distribución, y la potencia desde la distribución hacia el convertidor de baja tensión y el módulo de exportación.

#### Scenario: Cadena de generación térmica
- **WHEN** el motor de combustión está en marcha (modo híbrido)
- **THEN** el modelo MUST permitir trazar el camino depósito → motor → generador → unidad de distribución mediante conexiones explícitas.

#### Scenario: Funcionamiento solo con baterías
- **WHEN** el motor de combustión está apagado (modo puramente eléctrico, `RGEN-13`)
- **THEN** el modelo MUST permitir trazar el camino baterías → unidad de distribución → `powerOutputTraction` sin pasar por el motor ni el generador.

### Requirement: Salidas de potencia por los puertos de contorno existentes
La planta motriz SHALL enlazar sus partes internas con sus puertos de contorno: la unidad de distribución con `powerOutputTraction`, el convertidor de baja tensión con `powerOutputAvionics` y el módulo de exportación con `powerOutputPayload`.

#### Scenario: Compatibilidad con la plataforma
- **WHEN** se valida `PlataformaUGV` y `SistemaUGVPesadoDual` en `09_sistema_ugv.sysml`
- **THEN** las conexiones `c_power_traction`, `c_power_control`, `c_power_navegacion`, `c_power_comms`, `c_payload_power` y `c_uav_power` MUST seguir siendo válidas sin modificarlas.

### Requirement: Gestión de energía conectada a todos los bloques
La parte de gestión de energía (PMS) SHALL tener un enlace de datos con el depósito, el motor, el generador, las baterías, la unidad de distribución, el convertidor y el módulo de exportación, y SHALL estar enlazada con el puerto de contorno `controlBus` para recibir órdenes del subsistema de Control (incluido el modo sigiloso, `RGEN-09`).

#### Scenario: Órdenes desde Control
- **WHEN** el subsistema de Control envía una orden por `c_pms_control`
- **THEN** el modelo MUST permitir trazarla desde `controlBus` hasta la gestión de energía y desde esta hasta cada bloque gestionado.

### Requirement: Vistas de la planta motriz
`Modelos/11_vistas.sysml` SHALL incluir una vista de interconexión (`InterconnectionView`) y una vista general (`GeneralView`) dedicadas a `PlantaMotrizHibrida`.

#### Scenario: Esquema de conexiones visible
- **WHEN** se abre la vista de interconexión de la planta motriz en Spec42
- **THEN** MUST mostrarse los bloques generales, sus puertos y las conexiones de combustible, mecánicas, eléctricas y de datos.

### Requirement: Vista de la planta motriz integrada en el sistema
`Modelos/11_vistas.sysml` SHALL incluir una vista de interconexión que muestre la planta motriz junto con los subsistemas alimentados por su potencia de aviónica y de carga de pago, o enlazados por datos (control, navegación, comunicaciones, carga de pago y UAV), y las conexiones existentes entre ellos.

#### Scenario: Alimentación de la aviónica visible desde la planta
- **WHEN** se abre la vista de la planta motriz integrada en el sistema en Spec42
- **THEN** MUST verse `powerOutputAvionics` conectado con `control.powerInput`, `navegacion.powerInput` y `comunicaciones.powerInput`, `powerOutputPayload` con la carga de pago y el UAV, y `controlBus` con `control.dataBus`.

#### Scenario: Montaje y tracción en la vista de plataforma
- **WHEN** se buscan las conexiones de la planta con la barcaza y el tren de rodaje
- **THEN** `c_barcaza_powertrain` y `c_power_traction` MUST seguir visibles en `vistaConexionesPlataforma`.

### Requirement: Preservación de requisitos y contorno existentes
El cambio SHALL conservar intactos los puertos de contorno existentes de `PlantaMotrizHibrida` y la restricción de `ReqPotenciaMinimaPlataforma` (`RLT1-09`, `>= 140.0`). Por autorización expresa del autor (2026-12-03, Issue #25), `ReqExportacionEnergia` (`RGEN-19`) pasa de `{ true }` a `planta.potenciaExportacionKW >= 120.0` con el rótulo `[OPCIONAL]`, y `capacidadBateriaKWh` pasa de `Real` a `Energia`.

#### Scenario: Validación sin regresiones
- **WHEN** se ejecuta `spec42 check Modelos` tras el cambio
- **THEN** el resultado MUST ser 0 errores y 0 avisos.

#### Scenario: Contorno existente intacto
- **WHEN** se comparan los puertos de contorno con los de `main`
- **THEN** `chassisMount`, `powerOutputTraction`, `powerOutputAvionics`, `powerOutputPayload`, `powerOutputAuxiliar` y `controlBus` y sus enlaces MUST seguir sin cambios.

### Requirement: Salida auxiliar de potencia para el cabestrante de autorrecuperación
`PlantaMotrizHibrida` SHALL exponer un puerto de contorno `powerOutputAuxiliar`, enlazado con la salida `salidaAuxiliar` de la unidad de distribución (alta tensión), para alimentar el cabestrante de la barcaza (`RGEN-23`, `RGEN-26`, Issue #31). Será independiente de `powerOutputAvionics` y `powerOutputPayload` y SHALL NOT llevar aún atributos de tensión ni potencia.

#### Scenario: Salida auxiliar enlazada con el bus de alta tensión
- **WHEN** se inspecciona `PlantaMotrizHibrida` en la vista de interconexión de la planta motriz
- **THEN** MUST verse el puerto `powerOutputAuxiliar` enlazado con `distribucionPotencia.salidaAuxiliar`, sin pasar por el convertidor de baja tensión ni por el módulo de exportación.

#### Scenario: Gestión por el PMS
- **WHEN** el PMS debe habilitar o cortar la alimentación del cabestrante
- **THEN** el modelo MUST permitir trazar la orden por el enlace existente `c_pms_distribucion` hasta la unidad de distribución que contiene `salidaAuxiliar`, sin añadir enlaces de datos nuevos.

#### Scenario: Sin regresiones en las salidas existentes
- **WHEN** se ejecuta `spec42 check Modelos` y se renderizan todas las vistas tras añadir la salida auxiliar
- **THEN** el resultado MUST ser 0 errores y 0 avisos, todas las vistas MUST renderizarse, y los puertos `powerOutputTraction`, `powerOutputAvionics`, `powerOutputPayload`, `chassisMount` y `controlBus` y sus enlaces MUST seguir sin cambios.

#### Scenario: Conexión con la barcaza pendiente de acuerdo
- **WHEN** se busca la conexión entre `plantaMotriz.powerOutputAuxiliar` y `barcaza.powerInputCabestrante`
- **THEN** MUST NOT declararse en este cambio, porque pertenece al archivo compartido `09_sistema_ugv.sysml` y se acuerda con el equipo en el Issue #31.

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

### Requirement: Flujo funcional del PMS
El paquete SHALL definir `action def GenerarYGestionarEnergia`, alineada con `Problema::Func_GenerarYGestionarEnergia`, con acciones para el modo híbrido normal, el modo puramente eléctrico (`RGEN-13`), la regeneración en frenada (`RGEN-12`), la exportación (`RGEN-19`) y la recarga externa (`RGEN-18`), y `PlantaMotrizHibrida` SHALL ejecutarla con `perform action`.

#### Scenario: Asignación funcional
- **WHEN** se inspecciona `PlantaMotrizHibrida`
- **THEN** MUST contener `perform action gestionarEnergia : GenerarYGestionarEnergia` con las cinco acciones.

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
