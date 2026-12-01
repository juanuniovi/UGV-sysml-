## ADDED Requirements

### Requirement: Medidas de Eficacia (MoEs) cuantitativas de SistemaIluminacion
El bloque `SistemaIluminacion` en `Modelos/04_3_iluminacion.sysml` SHALL completar sus atributos cuantitativos (MoEs) con `masaTotalKg : Masa`, `flujoLuminosoLumenes : Real`, `rangoRegulacionMinPorcentaje : Real = 0.0` y `rangoRegulacionMaxPorcentaje : Real = 100.0`, complementando `anguloCoberturaDeg : Real = 360.0`, `potenciaConsumoWatts : Potencia` y `alcanceEfectivoMetros : Longitud` con unidades coherentes con `TiposBase`.

#### Scenario: Atributos MoE completos en SistemaIluminacion
- **WHEN** se inspecciona `SubsistemaIluminacion::SistemaIluminacion`
- **THEN** expone `masaTotalKg : Masa`, `potenciaConsumoWatts : Potencia`, `alcanceEfectivoMetros : Longitud`, `anguloCoberturaDeg : Real = 360.0`, `flujoLuminosoLumenes : Real`, `rangoRegulacionMinPorcentaje : Real = 0.0` y `rangoRegulacionMaxPorcentaje : Real = 100.0`
