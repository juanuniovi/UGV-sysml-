## ADDED Requirements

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
