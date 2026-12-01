## ADDED Requirements

### Requirement: Medidas de Eficacia (MoEs) cuantitativas de SistemaNavegacion
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL incorporar atributos cuantitativos (MoEs) con tipos de `TiposBase` y `ScalarValues` en `SistemaNavegacion`, sensores radiantes, cámaras, `OdometriaVisualInercialVIO` y `ModuloDeteccionEvasion` para soportar balances de masa, consumo eléctrico y prestaciones de percepción, fusión y navegación sin GNSS.

#### Scenario: Atributos MoE en SistemaNavegacion, percepción y odometría VIO
- **WHEN** se inspeccionan los bloques de `SubsistemaNavegacion`
- **THEN** `SistemaNavegacion` expone `masaTotalKg : Masa` y `potenciaConsumoWatts : Potencia`; `SensorLidar` y `SensorRadar` exponen `masaKg : Masa`, `potenciaConsumoWatts : Potencia` y `alcanceDeteccionMetros : Longitud` (además de `frecuenciaMuestreoHz : Real` en `SensorLidar`); `CamarasOpticas360`, `CamaraLateralImplementos` y `CamaraTermicaNocturna` exponen `masaKg : Masa` y `potenciaConsumoWatts : Potencia` (con `anguloCoberturaDeg : Real = 360.0` y `alcanceProfundidadMetros : Longitud` en `CamarasOpticas360`, y `alcanceDeteccionMetros : Longitud` en `CamaraTermicaNocturna`); `OdometriaVisualInercialVIO` expone `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `derivaPosicionPorcentaje : Real` y `frecuenciaActualizacionHz : Real`; y `ModuloDeteccionEvasion` expone `latenciaFusionMs : Real` y `margenSeguridadObstaculoMetros : Longitud`
