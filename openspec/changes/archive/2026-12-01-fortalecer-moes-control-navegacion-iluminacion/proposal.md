# Proposal

## Why

Los subsistemas **4.1 Control** (`Modelos/04_1_control.sysml`), **4.2 Navegación** (`Modelos/04_2_navegacion.sysml`) y **4.3 Iluminación** (`Modelos/04_3_iluminacion.sysml`) cuentan actualmente con su descomposición estructural, puertos y trazabilidad de requisitos contractuales (`RGEN-09`, `RGEN-17`, `RGEN-20`, `RGEN-22`, `RNAV-01`, `ROPE-01`, `ROPE-05`, `ROPE-06`), pero carecen de **Medidas de Eficacia (MoEs)** cuantitativas completas (masas, consumos eléctricos, alcances, latencias, frecuencias y métricas de deriva/cobertura) tipadas con `TiposBase`. Sin estos MoEs, no es posible realizar balances de masa y potencia en `PlataformaUGV` ni expresar restricciones formales verificables sobre atributos reales de dichos subsistemas.

## What Changes

- **Subsistema 4.1 Control (`Modelos/04_1_control.sysml`)**: Incorporación de atributos MoE en `SistemaControl`, `ComputadorAutonomia` y `ModuloFrenadoSeguridad` (masa total/parcial con `TiposBase::Masa`, consumo eléctrico con `TiposBase::Potencia`, frecuencia de planificación ROS 2, tiempo de respuesta del supervisor *watchdog*, tiempo de reacción de frenado y tasa máxima de desaceleración).
- **Subsistema 4.2 Navegación (`Modelos/04_2_navegacion.sysml`)**: Incorporación de atributos MoE en `SistemaNavegacion`, `SensorLidar`, `SensorRadar`, `CamarasOpticas360`, `CamaraLateralImplementos`, `CamaraTermicaNocturna`, `OdometriaVisualInercialVIO` y `ModuloDeteccionEvasion` (masas con `TiposBase::Masa`, consumos con `TiposBase::Potencia`, alcances efectivos con `TiposBase::Longitud`, cobertura angular 360°, frecuencias de muestreo/actualización, deriva posicional VIO y latencia de fusión).
- **Subsistema 4.3 Iluminación (`Modelos/04_3_iluminacion.sysml`)**: Completado de los MoEs de `SistemaIluminacion` añadiendo `masaTotalKg : Masa`, `flujoLuminosoLumenes : Real` y límites de regulación porcentual (`0.0` a `100.0 %`) junto a los ya existentes (`anguloCoberturaDeg`, `potenciaConsumoWatts`, `alcanceEfectivoMetros`).
- **Alcance y exclusiones**:
  - Se conservan intactos todos los requisitos contractuales existentes (`RGEN-09`, `RGEN-17`, `RGEN-20`, `RGEN-22`, `RNAV-01`, `ROPE-01`, `ROPE-05`, `ROPE-06`), sus `subject` y sus relaciones `satisfy`, sin modificar ni relajar ninguna cláusula del pliego.
  - Queda fuera de este cambio la edición de archivos ajenos (`09_sistema_ugv.sysml`, `11_vistas.sysml`, etc.) y la sustitución de las restricciones `require constraint { true }` o la actualización de `README.md`, que se abordarán en pasos posteriores o de forma coordinada.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se amplían las especificaciones existentes de los tres subsistemas. -->

### Modified Capabilities
- `subsistema-control`: Incorporación de atributos cuantitativos (MoEs) con unidades de `TiposBase` en `SistemaControl`, `ComputadorAutonomia` y `ModuloFrenadoSeguridad`.
- `subsistema-navegacion`: Incorporación de atributos cuantitativos (MoEs) con unidades de `TiposBase` en `SistemaNavegacion`, sensores radiantes/ópticos/térmicos, `OdometriaVisualInercialVIO` y `ModuloDeteccionEvasion`.
- `subsistema-iluminacion`: Completado de los atributos cuantitativos (MoEs) de `SistemaIluminacion` (`masaTotalKg : Masa`, `flujoLuminosoLumenes : Real` y rango de regulación).

## Impact

- **Archivos afectados**:
  - `Modelos/04_1_control.sysml`
  - `Modelos/04_2_navegacion.sysml`
  - `Modelos/04_3_iluminacion.sysml`
- **Requisitos relacionados**: `RGEN-09`, `RGEN-17`, `RGEN-20`, `RGEN-22`, `RNAV-01`, `ROPE-01`, `ROPE-05`, `ROPE-06`. No se produce conflicto ni alteración sobre ninguno de ellos; los MoEs introducidos actúan como atributos de ingeniería y soporte a balances internos de diseño sin atribuir umbrales numéricos inventados al pliego oficial.
- **Compatibilidad**: Cambio aditivo de atributos en `part def` existentes; preserva todos los puertos, `binding`, `connection`, `action` y `satisfy` vigentes.
