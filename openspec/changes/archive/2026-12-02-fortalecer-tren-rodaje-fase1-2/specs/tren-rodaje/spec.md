## ADDED Requirements

### Requirement: Restricciones verificables de traccion a ruedas y prestaciones de movilidad
El modelo `SubsistemaTrenRodaje` SHALL sustituir todas las cláusulas `require constraint { true }` por expresiones verificables en `ReqTraccionRuedas` (`RLT1-01`) y `ReqPrestacionesMovilidad` (`RLT1-03.a..e`).

#### Scenario: Verificacion de traccion a ruedas (RLT1-01)
- **WHEN** se evalúa `ReqTraccionRuedas` sobre `TrenRodajeRuedas`
- **THEN** la restricción MUST verificar que el tren emplea tracción a ruedas (`esTraccionRuedas`) y cuenta con al menos 4 ruedas (`numeroRuedas >= 4`).

#### Scenario: Verificacion de prestaciones todoterreno (RLT1-03)
- **WHEN** se evalúa `ReqPrestacionesMovilidad` sobre `TrenRodajeRuedas`
- **THEN** la restricción MUST verificar simultáneamente `velocidadCarreteraKmh >= 75.0`, `velocidadCampoTravesKmh >= 50.0`, `pendienteFrontalPct >= 60.0`, `pendienteLateralPct >= 30.0` y `obstaculoVerticalCm >= 30.0`.

### Requirement: Medidas de Efectividad (MoEs) y atributos fisicos tipados del tren de rodaje
El modelo `SubsistemaTrenRodaje` SHALL tipar sus magnitudes físicas y MoEs de movilidad mediante tipos de `TiposBase` (`Masa`, `Longitud`, `Velocidad`, `Porcentaje`, `Potencia`) en `TrenRodajeRuedas` y sus subcomponentes.

#### Scenario: Coherencia de magnitudes con TiposBase
- **WHEN** se inspeccionan los atributos de `TrenRodajeRuedas`, `RuedaTraccionIndependiente`, `SuspensionNeumaticaRegulable`, `ServodireccionMultieje` y `SistemaFrenadoServicio`
- **THEN** las masas MUST usar `TiposBase::Masa`, las velocidades `TiposBase::Velocidad`, las pendientes `TiposBase::Porcentaje` y las longitudes/alturas `TiposBase::Longitud`.

### Requirement: Arquitectura interna de puertos y conexiones IBD del tren de rodaje
`TrenRodajeRuedas` SHALL declarar puertos mecánicos, eléctricos y de bus de control en sus cuatro subcomponentes y conectarlos internamente con `connection`, manteniendo intactos los puertos de contorno (`chassisMount`, `powerInput`, `controlBus`).

#### Scenario: Cadena mecanica, electrica y drive-by-wire interna
- **WHEN** se inspecciona el IBD interno de `TrenRodajeRuedas`
- **THEN** `suspensionNeumatica`, `servodireccion` y `sistemaFrenadoServicio` MUST conectarse a `ruedas`, y los puertos de contorno (`chassisMount`, `powerInput`, `controlBus`) MUST permanecer compatibles con `SistemaUGV::PlataformaUGV`.

### Requirement: Flujo funcional de movilidad y vistas propias en 11_vistas.sysml
`SubsistemaTrenRodaje` SHALL declarar el flujo funcional `DesplazarseTodoterreno` asignado mediante `perform action` en `TrenRodajeRuedas`, y `VistasUGV` SHALL incluir `vistaEstructuraTrenRodaje`, `vistaConexionesTrenRodaje` y `vistaConexionesBarcazaRodaje` usando nombres cualificados en `expose`.

#### Scenario: Renderizado limpio de vistas de rodaje y movilidad en Spec42
- **WHEN** se ejecuta `spec42 check Modelos` y `spec42 diagram Modelos --view <vista>` sobre todas las vistas de `Modelos/11_vistas.sysml`
- **THEN** las vistas de tren de rodaje, la vista conjunta `vistaConexionesBarcazaRodaje` y el resto de vistas existentes MUST renderizarse con 0 errores y 0 avisos, sin cajas duplicadas en `vistaConexionesTrenRodaje`.
