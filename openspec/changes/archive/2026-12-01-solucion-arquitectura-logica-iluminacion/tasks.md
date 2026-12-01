# Tasks

## 1. Flujo ROS de intensidad y definición local de `SysReq` (`Modelos/04_3_iluminacion.sysml`)

- [x] 1.1 Añadir `requirement def SysReq` en `SubsistemaIluminacion` con `pliego : String`, `prioridad : String` y `verificacion : String`, verificando que no se modifica `Modelos/00_tipos_base.sysml`.
- [x] 1.2 Completar `Intensidad` con metadatos de consigna modificable vía ROS (`nivelPorcentaje : Real`, `origenConsignaROS : String = "ROS2"`) manteniendo `PuertoIntensidadIluminacion` compatible con `04_1_control.sysml`.

## 2. Arquitectura lógica de 4 focos cardinales en `SistemaIluminacion`

- [x] 2.1 Definir `part def FocoIluminacion` (apertura 90°–120°, regulación ROS 0–100 %, MoEs y puertos `powerInput`, `entradaIntensidad`) con `dependency from FocoIluminacion to SistemaIluminacion;`.
- [x] 2.2 Descomponer `SistemaIluminacion` en `focoNorte`, `focoSur`, `focoEste` y `focoOeste`, añadir los atributos agregados verificables (`numFocos = 4`, `anguloFocoMinDeg = 90.0`, `anguloFocoMaxDeg = 120.0`, `intensidadModificableROS = true`) y conectar `powerInput` y `entradaIntensidad` a los 4 focos.

## 3. Requisitos de sistema verificables `SR-ILU-*` y trazabilidad

- [x] 3.1 Definir `SR-ILU-01` (4 focos cardinales 90°–120° para 360°) y `SR-ILU-02` (intensidad modificable con ROS) `: SysReq` con `require constraint` sobre `subject ilum : SistemaIluminacion`.
- [x] 3.2 Declarar las dependencias de derivación 1:1 hacia `ReqConscienciaSituacionalIluminacion360`, refinamiento hacia `SistemaIluminacion`/`Intensidad` y `satisfy` único en `SistemaIluminacion`, preservando el `satisfy` único de `RGEN-20`.

## 4. Validación del modelo

- [x] 4.1 Ejecutar `openspec validate solucion-arquitectura-logica-iluminacion` y verificar que la propuesta y especificaciones pasan sin errores.
- [ ] 4.2 Validar la sintaxis completa del modelo y el renderizado de vistas con Spec42 (`spec42 check Modelos` y vistas afectadas); **pendiente**: `spec42` no está disponible en el `PATH` ni en `.vscode/extensions` de este entorno.

## Workflow follow-up

- Archivar el cambio (`opsx-archive`) una vez completadas y verificadas todas las tareas.
