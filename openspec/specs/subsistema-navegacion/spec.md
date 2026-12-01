# subsistema-navegacion Specification

## Purpose

Especifica la arquitectura interna, bloques tipados, puertos, conexiones, acciones, requisitos y vistas del subsistema **4.2 Navegación** (`SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml`), encargado de la percepción sensorial radiante (`SensorLidar`, `SensorRadar`) y no radiante (`SistemaVisionComputador`, `CamarasOpticas360`, `CamaraTermicaNocturna`), la detección y evasión de obstáculos estáticos y dinámicos (`ModuloDeteccionEvasion`, `RGEN-09`, `ROPE-06`), la odometría visual-inercial en entorno GNSS denegado (`OdometriaVisualInercialVIO`, `RNAV-01`) y su interconexión con `SistemaControl` en `PlataformaUGV`.

> **Nota de autorización de requisitos (`AGENTS.md`)**: El usuario ha confirmado y autorizado explícitamente la eliminación de `SistemaNavegacionControl` (`navegacionControl`) y la reasignación del `subject` / `satisfy` de `ReqNavegacionGNSSDenegado` (`RNAV-01`) y `ReqDeteccionObstaculosModoSigiloso` (`RGEN-09`) hacia `SistemaNavegacion`, preservando íntegramente el texto, las restricciones y la trazabilidad del pliego.

## Requirements

### Requirement: Separación estructural del Subsistema 4.2 de Navegación (RGEN-09, RNAV-01, ROPE-06, RGEN-20, RGEN-22)
El modelo SHALL definir en `Modelos/04_2_navegacion.sysml` el paquete `SubsistemaNavegacion` con el bloque `SistemaNavegacion`, integrando dos subpartes contenedoras: `camaras : SubsistemaCamaras` (que agrupa `camarasOpticas360` con visión de profundidad 360°, las dos cámaras laterales independientes `camaraLateralIzquierda` y `camaraLateralDerecha` para visualización de implementos y estado lateral del UGV, y `camaraTermicaNocturna` con identificación de puntos calientes) y `sensores : SubsistemaSensores` (que agrupa los sensores radiantes `sensoresLidar` y `sensoresRadar` y los nuevos sensores físicos del tren de rodaje `transductoresRodaje : TransductoresContactoDinamicos`), manteniendo únicamente `moduloDeteccionEvasion` y `odometriaVisualInercialVIO` directamente en `SistemaNavegacion` (fuera de `camaras` y `sensores`), sin nodo intermedio de visión por computador.

> **Nota de autorización (`AGENTS.md`)**: El usuario (ingeniero de sistemas de la parte 4 de Navegación y Control) ha autorizado explícitamente eliminar `SistemaVisionComputador` (`sistemaVisionComputador`) como nodo intermedio en `SistemaNavegacion` y conectar directamente la información óptica y térmica de `camaras` hacia `moduloDeteccionEvasion`.

#### Scenario: Composición interna de SistemaNavegacion
- **WHEN** se inspecciona la estructura de `SubsistemaNavegacion::SistemaNavegacion`
- **THEN** contiene `part camaras : SubsistemaCamaras` (con `camarasOpticas360`, `camaraLateralIzquierda`, `camaraLateralDerecha` y `camaraTermicaNocturna`), `part sensores : SubsistemaSensores` (con `sensoresLidar`, `sensoresRadar` y `transductoresRodaje`), y en el nivel de `SistemaNavegacion` mantiene `part moduloDeteccionEvasion : ModuloDeteccionEvasion` y `part odometriaVisualInercialVIO : OdometriaVisualInercialVIO`, sin `sistemaVisionComputador`

### Requirement: Interconexiones internas de percepción, apagado desde Comunicaciones y enlace con Control en PlataformaUGV (RGEN-09, RNAV-01)
El bloque `SistemaNavegacion` SHALL conectar internamente las salidas de `sensores` (`sensoresLidar` y `sensoresRadar`) y las salidas óptica y térmica de `camaras` (`salidaOptica` y `salidaTermica`) directamente con `moduloDeteccionEvasion`, conectar `entradaModoDeteccion` a través de `sensores` con `sensoresLidar` y `sensoresRadar` para ejecutar su apagado/encendido mediante el ítem de control `ControlEmisionSigilosoNormal` desde `SistemaComunicacionesEmbarcado`, exponer `salidaObstaculos` y `salidaOdometria` hacia `SistemaControl`, y conectar directamente tanto la salida de vídeo de `camaras` (`salidaVideoTeleoperacion`) como la salida en tiempo real de `transductoresRodaje` en `sensores` (`salidaEstadoRodaje`) hacia `SistemaComunicacionesEmbarcado` en `PlataformaUGV` (`Modelos/09_sistema_ugv.sysml`, `RGEN-22`).

#### Scenario: Conexión directa de sensores y cámaras hacia el módulo de detección y evasión
- **WHEN** `camaras` capta los flujos óptico y térmico y `sensores` capta los datos LiDAR y radar
- **THEN** `camaras.salidaOptica` se conecta directamente a `moduloDeteccionEvasion.entradaOptica` (`c_camaras_optica_deteccion`), `camaras.salidaTermica` se conecta directamente a `moduloDeteccionEvasion.entradaTermica` (`c_camaras_termica_deteccion`), y `sensores.salidaLidar` y `sensores.salidaRadar` se conectan directamente a `moduloDeteccionEvasion.entradaLidar` y `moduloDeteccionEvasion.entradaRadar`

#### Scenario: Apagado de LiDAR y radar desde Comunicaciones en modo SIGILOSO y entrega de obstáculos a Control
- **WHEN** `PlataformaUGV` ensambla `part comunicaciones : SistemaComunicacionesEmbarcado`, `part navegacion : SistemaNavegacion` y `part control : SistemaControl`
- **THEN** `comunicaciones.salidaModoDeteccion` se conecta a `navegacion.entradaModoDeteccion` (y de ahí a `sensores` para apagar `sensoresLidar` y `sensoresRadar` en modo `SIGILOSO` mediante `ControlEmisionSigilosoNormal`), `navegacion.salidaObstaculos` se conecta a `control.entradaObstaculos` y `navegacion.salidaOdometria` se conecta a `control.entradaOdometria`

#### Scenario: Envío de vídeo de cámaras y estado del tren de rodaje hacia Comunicaciones para teleoperación (RGEN-22)
- **WHEN** `camaras` capta las imágenes de 360° con profundidad, laterales de implementos/UGV y cámara térmica de puntos calientes, y `sensores.transductoresRodaje` adquiere el estado en tiempo real del tren de rodaje
- **THEN** `camaras` envía toda la información de vídeo hacia `comunicaciones.entradaVideoTeleoperacion` (`c_nav_video_comms`) y `sensores.transductoresRodaje` envía la información del tren de rodaje hacia `comunicaciones.entradaEstadoRodaje` (`c_nav_rodaje_comms`) para facilitar la teleoperación del UGV

### Requirement: Trazabilidad de requisitos RNAV-01 y RGEN-09 sobre SistemaNavegacion y vista conjunta con Control
El paquete `SubsistemaNavegacion` SHALL mantener los requisitos `ReqNavegacionGNSSDenegado` (`RNAV-01`), `ReqDeteccionObstaculosModoSigiloso` (`RGEN-09`) y `ReqConcienciaSituacionalVisionSensores` (`RGEN-22`) con `subject nav : SistemaNavegacion` y satisfacción formal `satisfy`, y `Modelos/11_vistas.sysml` SHALL representar en la vista conjunta (`vistaEstructuraNavegacionControl` y `vistaConexionesNavegacionControl`) tanto `SistemaControl` como `SistemaNavegacion` (incluyendo sus subpartes `camaras` y `sensores` y sus conexiones con Comunicaciones).

#### Scenario: Verificación de trazabilidad y vista conjunta de Navegación y Control en Spec42
- **WHEN** se valida el modelo con Spec42 (`vistaRequisitos`, `vistaEstructuraNavegacionControl` y `vistaConexionesNavegacionControl`)
- **THEN** los requisitos `RNAV-01`, `RGEN-09` y `RGEN-22` quedan trazados sin errores ni advertencias y se visualizan las subpartes `camaras` y `sensores` junto con sus conexiones internas y hacia `comunicaciones`

### Requirement: Detección y evasión de obstáculos en modo autónomo (ROPE-06)
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL definir `ReqDeteccionEvasionObstaculos` con `subject nav : SistemaNavegacion;` conteniendo la cita contractual de `ROPE-06`, y `SistemaNavegacion` SHALL incorporar la relación `satisfy ReqDeteccionEvasionObstaculos by moduloDeteccionEvasion;` (con satisfacción formal en `PlataformaUGV`), garantizando la capacidad de detectar y evadir obstáculos estáticos y dinámicos tanto en modo NORMAL como SIGILOSO.

#### Scenario: Detección y evasión de obstáculos en modo autónomo
- **WHEN** el UGV opera en modo `AUTÓNOMO` en modo de detección `NORMAL` o `SIGILOSO`
- **THEN** `moduloDeteccionEvasion` fusiona el entorno y emite `salidaObstaculos` permitiendo el recálculo de trayectorias y maniobras de evasión, quedando satisfecho formalmente `ReqDeteccionEvasionObstaculos` (`ROPE-06`)

### Requirement: Medidas de Eficacia (MoEs) cuantitativas de SistemaNavegacion
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL incorporar atributos cuantitativos (MoEs) con tipos de `TiposBase` y `ScalarValues` en `SistemaNavegacion`, sensores radiantes, cámaras, `OdometriaVisualInercialVIO` y `ModuloDeteccionEvasion` para soportar balances de masa, consumo eléctrico y prestaciones de percepción, fusión y navegación sin GNSS.

#### Scenario: Atributos MoE en SistemaNavegacion, percepción y odometría VIO
- **WHEN** se inspeccionan los bloques de `SubsistemaNavegacion`
- **THEN** `SistemaNavegacion` expone `masaTotalKg : Masa` y `potenciaConsumoWatts : Potencia`; `SensorLidar` y `SensorRadar` exponen `masaKg : Masa`, `potenciaConsumoWatts : Potencia` y `alcanceDeteccionMetros : Longitud` (además de `frecuenciaMuestreoHz : Real` en `SensorLidar`); `CamarasOpticas360`, `CamaraLateralImplementos` y `CamaraTermicaNocturna` exponen `masaKg : Masa` y `potenciaConsumoWatts : Potencia` (con `anguloCoberturaDeg : Real = 360.0` y `alcanceProfundidadMetros : Longitud` en `CamarasOpticas360`, y `alcanceDeteccionMetros : Longitud` en `CamaraTermicaNocturna`); `OdometriaVisualInercialVIO` expone `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `derivaPosicionPorcentaje : Real` y `frecuenciaActualizacionHz : Real`; y `ModuloDeteccionEvasion` expone `latenciaFusionMs : Real` y `margenSeguridadObstaculoMetros : Longitud`

### Requirement: Arquitectura lógica de 8 cámaras en SubsistemaCamaras (RGEN-20, RGEN-22)
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL detallar `SubsistemaCamaras` con 8 cámaras lógicas: 2 laterales (`camaraLateralIzquierda`, `camaraLateralDerecha`), 2 térmicas (`camaraTermicaDelantera`, `camaraTermicaTrasera`) y 4 ópticas en esquina (`camaraEsquinaDelanteraIzquierda`, `camaraEsquinaDelanteraDerecha`, `camaraEsquinaTraseraIzquierda`, `camaraEsquinaTraseraDerecha`) para visión 360° en profundidad.

#### Scenario: Composición lógica de 8 cámaras en SubsistemaCamaras
- **WHEN** se inspecciona `SubsistemaNavegacion::SubsistemaCamaras`
- **THEN** contiene 2 instancias de `CamaraLateralImplementos`, 2 instancias de `CamaraTermicaNocturna` (delantera y trasera) y 4 instancias de `CamaraOpticaEsquina` (una por esquina del UGV), con trazabilidad `dependency` hacia los bloques conceptuales de Fase 1

### Requirement: Puertos, flujos tipados y conexiones de las 8 cámaras
Cada cámara lógica en `SubsistemaCamaras` SHALL exponer puertos tipados con flujo, unidad y dirección explícitos (`puertoVideo : PuertoVideoOptico`, `salidaVideoComms : DataBusPort` y `powerInput : ElectricalPowerPort`), enlazando las 4 cámaras de esquina y las 2 laterales con `salidaOptica`, las 2 térmicas con `salidaTermica`, y las 8 cámaras con `salidaVideoTeleoperacion`.

#### Scenario: Flujos y conexiones internas de SubsistemaCamaras
- **WHEN** se inspeccionan los puertos y enlaces de `SubsistemaCamaras`
- **THEN** `DatosVideoCamaras` define tipo, resolución/tasa y unidad explícita, `SubsistemaCamaras` expone `powerInput : ElectricalPowerPort` distribuido a las 8 cámaras, y todas las salidas quedan conectadas a `salidaOptica`, `salidaTermica` y `salidaVideoTeleoperacion`

### Requirement: Requisitos de sistema verificables SR-CAM trazados a Fase 1
El paquete `SubsistemaNavegacion` SHALL definir `SysReq` localmente y formalizar requisitos `SR-CAM-* : SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`), `require constraint` verificable, `dependency` de derivación 1:1 hacia una necesidad de Fase 1, `dependency` de refinamiento hacia elementos del problema y `satisfy` único en `SubsistemaCamaras`.

#### Scenario: Verificabilidad y trazabilidad de requisitos SR-CAM-*
- **WHEN** se inspeccionan los requisitos `SR-CAM-*` en `SubsistemaNavegacion`
- **THEN** cada `SR-CAM-*` declara `pliego`, `prioridad`, `verificacion`, una restricción cuantitativa sobre atributos tipados de `SubsistemaCamaras`, una única dependencia de derivación hacia `ReqConcienciaSituacionalVisionSensores` (`RGEN-22`) o `ReqConscienciaSituacionalIluminacion360` (`RGEN-20`), al menos una dependencia de refinamiento y una única cláusula `satisfy` en `SubsistemaCamaras`

### Requirement: Arquitectura lógica de 2 radares 4D y 1 LiDAR 3D superior en SubsistemaSensores (RGEN-09, ROPE-06)
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL detallar `SubsistemaSensores` con 2 radares 4D (`radar4DDelantero`, `radar4DTrasero` : `SensorRadar4D`) y 1 LiDAR 3D superior (`lidar3DSuperior` : `SensorLidar3D`) para generación de mapas 360°, manteniendo `transductoresRodaje` y trazabilidad `dependency` hacia `SensorRadar` y `SensorLidar`.

#### Scenario: Composición lógica de sensores radiantes en SubsistemaSensores
- **WHEN** se inspecciona `SubsistemaNavegacion::SubsistemaSensores`
- **THEN** contiene `radar4DDelantero`, `radar4DTrasero` (con percepción 4D de distancia, acimut, elevación y velocidad radial) y `lidar3DSuperior` (con cobertura horizontal 360° para generación de mapas 3D), además de `transductoresRodaje`

### Requirement: Flujos tipados, alimentación y control sigiloso en SubsistemaSensores
`DatosLidar` y `DatosRadar` SHALL declarar atributos tipados de percepción 3D/4D con unidades explícitas, y `SubsistemaSensores` SHALL distribuir `powerInput : ElectricalPowerPort` y `controlModoDeteccion : DataBusPort` a los 3 sensores radiantes, manteniendo intactas las salidas `salidaLidar`, `salidaRadar` y `salidaEstadoRodaje`.

#### Scenario: Enlaces de datos, potencia y modo sigiloso en SubsistemaSensores
- **WHEN** se inspeccionan los puertos y conexiones de `SubsistemaSensores`
- **THEN** `radar4DDelantero`, `radar4DTrasero` y `lidar3DSuperior` reciben alimentación desde `powerInput` y orden de inhibición desde `controlModoDeteccion`, y entregan sus flujos tipados hacia `salidaRadar` y `salidaLidar`

### Requirement: Requisitos de sistema verificables SR-SEN trazados a Fase 1
El paquete `SubsistemaNavegacion` SHALL formalizar requisitos `SR-SEN-* : SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`), `require constraint` verificable sobre `SubsistemaSensores`, derivación 1:1 a Fase 1, refinamiento a los bloques conceptuales y `satisfy` único en `SubsistemaSensores`.

#### Scenario: Verificabilidad y trazabilidad de requisitos SR-SEN-*
- **WHEN** se inspeccionan los requisitos `SR-SEN-*` en `SubsistemaNavegacion`
- **THEN** cada `SR-SEN-*` declara `pliego`, `prioridad`, `verificacion`, una restricción cuantitativa sobre `SubsistemaSensores`, una única dependencia de derivación hacia `ReqDeteccionObstaculosModoSigiloso` (`RGEN-09`) o `ReqDeteccionEvasionObstaculos` (`ROPE-06`), al menos una dependencia de refinamiento y una única cláusula `satisfy` en `SubsistemaSensores`
