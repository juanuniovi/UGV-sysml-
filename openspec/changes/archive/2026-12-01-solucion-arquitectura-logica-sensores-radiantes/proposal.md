# Proposal

## Why

Siguiendo la Fase de Solución iniciada en `SubsistemaCamaras`, el subsistema `SubsistemaSensores` en `Modelos/04_2_navegacion.sysml` mantiene todavía una representación conceptual genérica (`sensoresLidar : SensorLidar` y `sensoresRadar : SensorRadar`). Para materializar la arquitectura lógica de percepción radiante del UGV, se necesita especificar **2 radares 4D** (uno delantero y otro trasero) y **1 LiDAR 3D superior** capaz de generar mapas 360°, junto con sus flujos tipados, alimentación, control de emisión sigilosa y requisitos verificables `SR-SEN-*`.

## What Changes

- **Arquitectura lógica de sensores radiantes en `SubsistemaSensores` (`Modelos/04_2_navegacion.sysml`)**:
  - **2 radares 4D** (`radar4DDelantero` y `radar4DTrasero` de tipo `SensorRadar4D`), con medición 4D (distancia, acimut, elevación y velocidad radial/Doppler) y procedencia `dependency from SensorRadar4D to SensorRadar;`.
  - **1 LiDAR 3D superior** (`lidar3DSuperior` de tipo `SensorLidar3D`) montado en la parte superior del UGV para generar mapas 360° (`coberturaHorizontalDeg = 360.0`), con procedencia `dependency from SensorLidar3D to SensorLidar;`.
  - Conservación de `transductoresRodaje : TransductoresContactoDinamicos` dentro de `SubsistemaSensores`.
- **Revisión de flujos, puertos y conexiones**:
  - Tipado explícito de `DatosLidar` (nube 3D, cobertura 360°, resolución angular, frecuencia de barrido) y `DatosRadar` (detecciones 4D con distancia, acimut, elevación y velocidad radial Doppler).
  - Incorporación de `port powerInput : ElectricalPowerPort` en `SubsistemaSensores` (enlazado desde `SistemaNavegacion.powerInput` y distribuido a `lidar3DSuperior`, `radar4DDelantero` y `radar4DTrasero`), y distribución de `controlModoDeteccion` a los 3 sensores radiantes para garantizar el apagado en modo `SIGILOSO` (`RGEN-09`).
- **Requisitos del sistema verificables (`SR-SEN-*`)**:
  - Definición de `SR-SEN-01` (2 radares 4D delantero y trasero), `SR-SEN-02` (1 LiDAR 3D superior 360°) y `SR-SEN-03` (apagado de emisión radiante en modo `SIGILOSO`) usando `SysReq`, con `require constraint`, derivación 1:1 a Fase 1 (`RGEN-09` / `ROPE-06`), refinamiento a `SensorRadar`/`SensorLidar` y `satisfy` único en `SubsistemaSensores`.
- **Alcance y exclusiones**:
  - No se modifican los puertos externos de `SubsistemaSensores` (`salidaLidar`, `salidaRadar`, `controlModoDeteccion`, `salidaEstadoRodaje`, más la adición interna de `powerInput` conectado dentro de `SistemaNavegacion`), ni se editan archivos ajenos (`09_sistema_ugv.sysml`, `11_vistas.sysml`, `00_tipos_base.sysml`).

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se amplía la especificación del subsistema de navegación. -->

### Modified Capabilities
- `subsistema-navegacion`: Descomposición lógica de `SubsistemaSensores` en 2 radares 4D (delantero y trasero) y 1 LiDAR 3D superior 360°, tipado de flujos `DatosLidar`/`DatosRadar`, alimentación y requisitos verificables `SR-SEN-*`.

## Impact

- **Archivo afectado**: `Modelos/04_2_navegacion.sysml` (propiedad del usuario; sin cambios en archivos compartidos).
- **Requisitos relacionados**: `RGEN-09` (`ReqDeteccionObstaculosModoSigiloso`), `ROPE-06` (`ReqDeteccionEvasionObstaculos`), `RGEN-22` (`ReqConcienciaSituacionalVisionSensores`). No se altera ningún requisito contractual vigente; los valores numéricos de `SR-SEN-*` se documentan como derivados de diseño de solución interna.
- **Compatibilidad**: Se preservan las conexiones de `SistemaNavegacion` hacia `ModuloDeteccionEvasion` y `PlataformaUGV`.
