## MODIFIED Requirements

### Requirement: Restricciones verificables de barcaza comun y remolque STANAG 4101
El modelo de `SubsistemaBarcaza` SHALL expresar condiciones verificables no triviales (sin `require constraint { true }`) basadas únicamente en criterios literales del pliego oficial, retirando los umbrales numéricos estimados sin dimensionado (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`) y conservando dichos atributos físicos como medidas sin umbral hasta la fase de dimensionado y catálogo.

#### Scenario: Verificacion de arquitectura comun modular (RGEN-03, RGEN-28)
- **WHEN** se evalúa `ReqBarcazaComun` o `SR_EST_02` sobre `BarcazaEstructural`
- **THEN** la restricción MUST verificar que la barcaza es común modular (`esBarcazaComunModular`) y dispone de al menos 3 puntos de interfaz normalizados para cargas de pago (`numInterfacesCarga >= 3`).

#### Scenario: Verificacion de casco protegido en V sin umbral estimado (RGEN-03)
- **WHEN** se evalúa `ReqProteccionCascoEnV` o `SR_EST_03` sobre `ChasisProtegidoEnV`
- **THEN** la restricción MUST verificar `chasis.tieneGeometriaCascoEnV` sin exigir un nivel STANAG estimado, manteniendo `nivelProteccionSTANAG : Integer` como atributo de medida sin umbral contractual.

#### Scenario: Verificacion de cabestrante y puntos de eslingas (RGEN-23, RGEN-26)
- **WHEN** se evalúa `ReqCabestranteAutoRecuperacion` o `SR_EST_04` sobre `CabestranteAutoRecuperacion`
- **THEN** la restricción MUST verificar `cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas` sin exigir un tiro estimado de 50 kN, manteniendo `capacidadTiroKN : Fuerza` como atributo de medida sin umbral contractual.

#### Scenario: Verificacion de gancho de remolque STANAG 4101 (RGEN-10, RLT1-14)
- **WHEN** se evalúa `ReqGanchoSTANAG4101` o `SR_EST_05` sobre `GanchoRemolqueSTANAG`
- **THEN** la restricción MUST verificar compatibilidad con la norma STANAG 4101 (`compatibleSTANAG4101`) y una capacidad de arrastre de al menos 3.000 kg (`capacidadArrastreKg >= 3000.0`).
