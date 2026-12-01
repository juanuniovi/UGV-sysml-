# Design

## Context

Véase `proposal.md`. En [04_2_navegacion.sysml](file:///C:/Users/mario/desktop/ugv/ugv-sysml-/Modelos/04_2_navegacion.sysml), `SubsistemaSensores` ya existe con los bloques conceptuales `SensorLidar` y `SensorRadar`, y el cambio previo `solucion-arquitectura-logica-camaras` ya introdujo `requirement def SysReq` localmente en `SubsistemaNavegacion`.

## Goals / Non-Goals

**Goals:**
- Desplegar **2 radares 4D** (`radar4DDelantero`, `radar4DTrasero` : `SensorRadar4D`) y **1 LiDAR 3D superior** (`lidar3DSuperior` : `SensorLidar3D`) para mapas 360° en `SubsistemaSensores`.
- Tipar `DatosLidar` y `DatosRadar` con atributos de nube 3D y detección 4D.
- Conectar `powerInput : ElectricalPowerPort` y `controlModoDeteccion` a los 3 sensores radiantes.
- Formalizar `SR-SEN-01`, `SR-SEN-02` y `SR-SEN-03` `: SysReq` con `require constraint`, `dependency` y `satisfy` único.

**Non-Goals:**
- No editar `00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `11_vistas.sysml` ni los requisitos contractuales existentes.

## Decisions

1. **Bloques lógicos `SensorRadar4D` y `SensorLidar3D` con procedencia a Fase 1**:
   - *Decisión*: Definir `part def SensorRadar4D` (con `mideVelocidadDoppler : Boolean = true`, `mideElevacion : Boolean = true`, `alcanceDeteccionMetros : Longitud = 120.0`, `frecuenciaActualizacionHz : Real = 20.0`, `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `emisionActiva : Boolean`) y `part def SensorLidar3D` (con `coberturaHorizontalDeg : Real = 360.0`, `generaMapa3D : Boolean = true`, `alcanceDeteccionMetros : Longitud = 100.0`, `frecuenciaMuestreoHz : Real = 10.0`, `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `emisionActiva : Boolean`). Se conservan `SensorRadar` y `SensorLidar` como bloques conceptuales para declarar `dependency from SensorRadar4D to SensorRadar;` y `dependency from SensorLidar3D to SensorLidar;` (*procede de*).
2. **Atributos agregados en `SubsistemaSensores`**:
   - `numRadares4D : Integer = 2`, `numLidars3D : Integer = 1`, `coberturaLidarHorizontalDeg : Real = 360.0`, `percepcion4DActiva : Boolean = true`, `alcanceRadarMinMetros : Longitud = 120.0`, `alcanceLidarMinMetros : Longitud = 100.0`, `soportaInhibicionSigilosa : Boolean = true`.
3. **Requisitos `SR-SEN-*` (derivados internos de solución)**:
   - `SR-SEN-01`: 2 radares 4D delantero y trasero (`numRadares4D == 2 and percepcion4DActiva and alcanceRadarMinMetros >= 120.0`, `pliego = "ROPE-06"`, `prioridad = "must"`, `verificacion = "ensayo"`), derivado de `ReqDeteccionEvasionObstaculos` y refinando `SensorRadar`.
   - `SR-SEN-02`: 1 LiDAR 3D superior para mapas 360° (`numLidars3D == 1 and coberturaLidarHorizontalDeg >= 360.0 and alcanceLidarMinMetros >= 100.0`, `pliego = "ROPE-06"`, `prioridad = "must"`, `verificacion = "ensayo"`), derivado de `ReqDeteccionEvasionObstaculos` y refinando `SensorLidar`.
   - `SR-SEN-03`: Inhibición de emisión radiante en modo `SIGILOSO` para los 3 sensores (`soportaInhibicionSigilosa`, `pliego = "RGEN-09"`, `prioridad = "must"`, `verificacion = "demostración"`), derivado de `ReqDeteccionObstaculosModoSigiloso` y refinando `SubsistemaSensores`.
   - Satisfacción única (`satisfy SR_SEN_01;`, `satisfy SR_SEN_02;`, `satisfy SR_SEN_03;`) dentro de `SubsistemaSensores`.

## Risks / Trade-offs

- [Validación en Spec42 diferida] → `spec42` no está disponible en este entorno; se seguirá exactamente la sintaxis SysML v2 ya usada en el cambio de cámaras y se dejará documentada la validación pendiente.
