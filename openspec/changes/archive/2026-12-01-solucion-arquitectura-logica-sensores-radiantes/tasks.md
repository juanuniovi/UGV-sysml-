# Tasks

## 1. Flujos tipados de LiDAR y radar (`Modelos/04_2_navegacion.sysml`)

- [x] 1.1 Tipar `DatosLidar` (nube 3D, cobertura horizontal, resolución angular y frecuencia de barrido) y `DatosRadar` (detecciones 4D: distancia, acimut, elevación y velocidad radial Doppler), verificando coherencia con `TiposBase` y `PuertoDatosLidar`/`PuertoDatosRadar`.

## 2. Arquitectura lógica de 2 radares 4D y 1 LiDAR 3D superior en `SubsistemaSensores`

- [x] 2.1 Definir `part def SensorRadar4D` y `part def SensorLidar3D` con sus atributos MoE, puertos (`puertoRadar`/`puertoLidar`, `controlModoDeteccion`, `powerInput`) y trazabilidad `dependency` hacia `SensorRadar` y `SensorLidar` (*procede de*).
- [x] 2.2 Reestructurar `SubsistemaSensores` con `radar4DDelantero`, `radar4DTrasero`, `lidar3DSuperior` y `transductoresRodaje`, añadiendo `port powerInput : ElectricalPowerPort` y atributos agregados verificables.
- [x] 2.3 Conectar `radar4DDelantero`, `radar4DTrasero` y `lidar3DSuperior` con `salidaRadar`, `salidaLidar`, `controlModoDeteccion` y `powerInput`, y enlazar `SistemaNavegacion.powerInput` con `sensores.powerInput`, preservando las interfaces hacia `ModuloDeteccionEvasion` y `PlataformaUGV`.

## 3. Requisitos de sistema verificables `SR-SEN-*` y trazabilidad

- [x] 3.1 Definir `SR-SEN-01` (2 radares 4D delantero y trasero), `SR-SEN-02` (1 LiDAR 3D superior 360°) y `SR-SEN-03` (inhibición de emisión en modo `SIGILOSO`) `: SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`) y `require constraint` sobre `subject sen : SubsistemaSensores`.
- [x] 3.2 Declarar las dependencias de derivación 1:1 y refinamiento hacia Fase 1 junto con `satisfy` único en `SubsistemaSensores`, verificando que no se alteran `RGEN-09`, `RGEN-22`, `RNAV-01` ni `ROPE-06`.

## 4. Validación del modelo

- [x] 4.1 Ejecutar `openspec validate solucion-arquitectura-logica-sensores-radiantes` y verificar que la propuesta y especificaciones pasan sin errores.
- [ ] 4.2 Validar la sintaxis completa del modelo y el renderizado de vistas con Spec42 (`spec42 check Modelos` y vistas afectadas); **pendiente**: `spec42` no está disponible en el `PATH` ni en `.vscode/extensions` de este entorno.

## Workflow follow-up

- Archivar el cambio (`opsx-archive`) una vez completadas y verificadas todas las tareas.
