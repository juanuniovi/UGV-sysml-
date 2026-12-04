# barcaza-chasis Specification

## Purpose
Especificar los requisitos técnicos y estructurales del subsistema de barcaza y chasis del UGV pesado, garantizando la arquitectura común de plataforma, protección balística y contraminas, capacidades de auto-recuperación y compatibilidad con interfaces de remolque STANAG.

## Requirements

### Requirement: Arquitectura de barcaza y proteccion estructural
El subsistema de barcaza SHALL proveer una estructura resistente común para todas las variantes del lote del UGV (RGEN-03), integrando un chasis inferior con geometría en V diseñado para desviar la onda de choque y proteger contra minas terrestres e IEDs.

#### Scenario: Blindaje en V contraminas
- **WHEN** se evalúa la resistencia del chasis inferior frente a detonaciones bajo el casco
- **THEN** la geometría en V MUST deflactar lateralmente los efectos de la sobrepresión y fragmentación.

#### Scenario: Plataforma comun modular
- **WHEN** se configuran diferentes variantes operativas del UGV sobre la misma barcaza
- **THEN** la estructura básica de la barcaza MUST permanecer invariable, admitiendo la integración modular de componentes internos y externos según RGEN-03.

### Requirement: Sistemas de recuperacion y remolque militar
La barcaza SHALL integrar un cabestrante motorizado de gran capacidad de autorrecuperación y puntos de anclaje con eslingas (RGEN-23 / RGEN-26), así como puntos normalizados de acoplamiento para arrastre de remolque bajo la norma militar STANAG 4101 (RGEN-10).

#### Scenario: Auto-recuperacion mediante cabestrante
- **WHEN** el vehículo queda encallado o requiere asistir a otra unidad en terreno difícil
- **THEN** el cabestrante MUST proporcionar fuerza de tracción mecánica suficiente para auto-recuperación en pendientes o terreno farragoso según RGEN-23 y RGEN-26.

#### Scenario: Remolque normalizado STANAG 4101
- **WHEN** el UGV deba ser remolcado o precise remolcar un vehículo táctico compatible de al menos 3.000 kg
- **THEN** el gancho de remolque MUST permitir el enganche directo y seguro bajo la norma STANAG 4101 según RGEN-10.

### Requirement: Rango de masa en vacio de la plataforma
La masa en vacío o tara de la plataforma con ruedas vinculada a la barcaza SHALL situarse obligatoriamente entre 3.500 kg y 7.000 kg, conforme a la prescripción contractual del pliego oficial CDTI (Anexo I §3.2.1, RLT1-06).

#### Scenario: Verificacion de masa tara
- **WHEN** se totaliza la masa del chasis estructural y componentes base de la plataforma
- **THEN** el valor resultante MUST satisfacer la restricción `masa >= 3500.0 and masa <= 7000.0`.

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

### Requirement: Medidas de Efectividad (MoEs) y atributos fisicos tipados de la barcaza
El modelo `SubsistemaBarcaza` SHALL declarar atributos físicos y MoEs de subsistema tipados con magnitudes de `TiposBase` (`Masa`, `Longitud`, `Fuerza`, `Potencia`), cubriendo presupuesto de masa por subcomponente, dimensiones envolventes, nivel de protección STANAG, capacidad de tiro del cabestrante y capacidad de arrastre del gancho.

#### Scenario: Coherencia de unidades con TiposBase
- **WHEN** se inspeccionan los atributos físicos de `BarcazaEstructural`, `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion` y `GanchoRemolqueSTANAG`
- **THEN** las masas MUST usar `TiposBase::Masa`, las longitudes `TiposBase::Longitud`, las fuerzas `TiposBase::Fuerza` y las potencias `TiposBase::Potencia`.

### Requirement: Arquitectura interna de puertos y conexiones IBD de la barcaza
`BarcazaEstructural` SHALL definir puertos en sus subcomponentes internos, conectar mecánicamente el chasis en V con el cabestrante y el gancho mediante `connection`, y enlazar mediante `binding` los puertos de contorno existentes y el puerto eléctrico `powerInputCabestrante`.

#### Scenario: Integridad del IBD interno y compatibilidad con 09_sistema_ugv.sysml
- **WHEN** se renderiza la vista de interconexiones de `BarcazaEstructural` y se valida el modelo completo con Spec42
- **THEN** `chasisProtegidoEnV` MUST aparecer conectado internamente a `cabestranteAutoRecuperacion` y `ganchoRemolqueSTANAG4101`, y todos los puertos externos usados por `SistemaUGV::PlataformaUGV` MUST mantenerse compatibles sin errores ni avisos.

### Requirement: Flujo funcional de soporte estructural y vistas propias en 11_vistas.sysml
`SubsistemaBarcaza` SHALL declarar el flujo funcional `SoportarYProtegerEstructura` asignado mediante `perform action` en `BarcazaEstructural` (alineado con `Problema::Func_SoportarYProteger`), y `VistasUGV` SHALL incluir las vistas propias `vistaEstructuraBarcaza` (`GeneralView`) y `vistaConexionesBarcaza` (`InterconnectionView`) usando nombres cualificados en `expose`.

#### Scenario: Renderizado de vistas propias de barcaza en Spec42
- **WHEN** se ejecuta `spec42 check Modelos` y `spec42 diagram Modelos --view <vista>` sobre todas las vistas de `Modelos/11_vistas.sysml`
- **THEN** `vistaEstructuraBarcaza`, `vistaConexionesBarcaza` y el resto de vistas existentes MUST renderizarse con 0 errores y 0 avisos.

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

### Requirement: Flujos internos tipados con direccion y puerto de control del cabestrante (Fase 3)
`SubsistemaBarcaza` SHALL definir ítems de flujo (`EsfuerzoTiroCabestrante`, `EsfuerzoArrastreRemolque`) con puertos internos direccionales conjugados (`PuertoTiroCabestrante`, `PuertoArrastreRemolque`) hacia `ChasisProtegidoEnV`, y SHALL exponer `controlCabestrante : DataBusPort` en `BarcazaEstructural` conectado a `CabestranteAutoRecuperacion::controlInput`.

#### Scenario: Direccionalidad y conjugacion de puertos internos de la barcaza
- **WHEN** se inspeccionan las conexiones `c_chasis_cabestrante` y `c_chasis_gancho` en `Modelos/01_barcaza.sysml`
- **THEN** cada conexión MUST unir un puerto emisor (`out item`) con su puerto conjugado (`~`) y mantener compatibilidad con `vistaConexionesBarcaza` y `09_sistema_ugv.sysml`.

#### Scenario: Preparacion del puerto de control remoto del cabestrante
- **WHEN** se inspecciona `BarcazaEstructural` y `CabestranteAutoRecuperacion`
- **THEN** `BarcazaEstructural::controlCabestrante` MUST estar conectado internamente a `cabestranteAutoRecuperacion.controlInput` mediante `DataBusPort` sin modificar archivos ajenos ni compartidos.
