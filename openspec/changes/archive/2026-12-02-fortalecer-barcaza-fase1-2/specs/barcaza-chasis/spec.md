## ADDED Requirements

### Requirement: Restricciones verificables de barcaza comun y remolque STANAG 4101
El modelo de `SubsistemaBarcaza` SHALL expresar condiciones verificables no triviales (sin `require constraint { true }`) para los requisitos `ReqBarcazaComun` (`RGEN-03`, `RGEN-28`) y `ReqGanchoSTANAG4101` (`RGEN-10`, `RLT1-14`), y SHALL rotular explícitamente en los docstrings los umbrales numéricos derivados de diseño interno que no figuren literalmente en el pliego (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`).

#### Scenario: Verificacion de arquitectura comun modular (RGEN-03, RGEN-28)
- **WHEN** se evalúa `ReqBarcazaComun` sobre `BarcazaEstructural`
- **THEN** la restricción MUST verificar que la barcaza es común modular (`esBarcazaComunModular`) y dispone de al menos 3 puntos de interfaz normalizados para cargas de pago (`numInterfacesCarga >= 3`).

#### Scenario: Verificacion de gancho de remolque STANAG 4101 (RGEN-10, RLT1-14)
- **WHEN** se evalúa `ReqGanchoSTANAG4101` sobre `GanchoRemolqueSTANAG`
- **THEN** la restricción MUST verificar compatibilidad con la norma STANAG 4101 (`compatibleSTANAG4101`) y una capacidad de arrastre de al menos 3.000 kg (`capacidadArrastreKg >= 3000.0`).

#### Scenario: Verificacion de cabestrante y puntos de eslingas (RGEN-23, RGEN-26)
- **WHEN** se evalúa `ReqCabestranteAutoRecuperacion` sobre `CabestranteAutoRecuperacion`
- **THEN** la restricción MUST verificar tanto la fuerza de tiro mínima derivada de diseño interno (`capacidadTiroKN >= 50.0`) como la presencia de puntos de anclaje con eslingas (`incluyePuntosEslingas`).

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
