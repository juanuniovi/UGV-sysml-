## ADDED Requirements

### Requirement: Requisitos de sistema de Fase 3 (SR-EST) con trazabilidad al Dominio del Problema
`SubsistemaBarcaza` SHALL definir localmente `requirement def SysReq` (`pliego`, `prioridad`, `verificacion`) y declarar los requisitos verificables de solución `SR-EST-01` a `SR-EST-05` redactados con `shall`, conservando intactos los requisitos `Req*` existentes.

#### Scenario: Trazabilidad completa de derivacion y refinamiento hacia Problema
- **WHEN** se inspeccionan los requisitos `SR-EST-01` a `SR-EST-05` en `Modelos/01_barcaza.sysml`
- **THEN** cada requisito MUST tener exactamente una relación `dependency` hacia una necesidad `Problema::SN_*` (*derivado de*) y al menos una relación `dependency` hacia un elemento de `Problema::*` (`MOE_*` o `Func_*`, *refina*).

#### Scenario: Criterio equilibrado de metodos de verificacion
- **WHEN** se revisan los atributos `verificacion` de `SR-EST-01` a `SR-EST-05`
- **THEN** `SR-EST-01`, `SR-EST-04` y `SR-EST-05` MUST emplear `"ensayo"`, `SR-EST-02` MUST emplear `"inspección"` y `SR-EST-03` MUST emplear `"análisis o simulación"`.

### Requirement: Trazabilidad de arquitectura logica y satisfaccion completa de subpartes
`SubsistemaBarcaza` SHALL declarar la procedencia lógica `dependency from BarcazaEstructural to Problema::SubsistemaEstructuralConceptual` y asignar cláusulas `satisfy` únicas para `SR-EST-01` a `SR-EST-05` cubriendo `BarcazaEstructural` y sus tres subcomponentes.

#### Scenario: Cobertura total y validacion Spec42 sin errores
- **WHEN** se ejecuta `spec42 check Modelos` y se renderizan las vistas de `Modelos/11_vistas.sysml`
- **THEN** cada subcomponente de la barcaza MUST satisfacer al menos un `SR-EST-*` sin duplicidades, con 0 errores y 0 avisos en Spec42.
