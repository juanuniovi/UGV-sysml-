## ADDED Requirements

### Requirement: Medidas de Eficacia (MoEs) cuantitativas de SistemaControl
El paquete `SubsistemaControl` en `Modelos/04_1_control.sysml` SHALL incorporar atributos cuantitativos (MoEs) con tipos de `TiposBase` y `ScalarValues` en `SistemaControl`, `ComputadorAutonomia` y `ModuloFrenadoSeguridad` para soportar el balance de masa, consumo eléctrico y prestaciones temporales de control y frenado de seguridad.

#### Scenario: Atributos MoE en SistemaControl y sus subpartes
- **WHEN** se inspeccionan los bloques de `SubsistemaControl`
- **THEN** `SistemaControl` expone `masaTotalKg : Masa` y `potenciaConsumoWatts : Potencia`, `ComputadorAutonomia` expone `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `frecuenciaPlanificacionHz : Real` y `tiempoRespuestaWatchdogMs : Real`, y `ModuloFrenadoSeguridad` expone `masaKg : Masa`, `tiempoReaccionFrenadoMs : Real` y `tasaDesaceleracionMaxMs2 : Real`
