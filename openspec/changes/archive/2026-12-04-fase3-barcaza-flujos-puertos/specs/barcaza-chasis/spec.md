## ADDED Requirements

### Requirement: Flujos internos tipados con direccion y puerto de control del cabestrante (Fase 3)
`SubsistemaBarcaza` SHALL definir ítems de flujo (`EsfuerzoTiroCabestrante`, `EsfuerzoArrastreRemolque`) con puertos internos direccionales conjugados (`PuertoTiroCabestrante`, `PuertoArrastreRemolque`) hacia `ChasisProtegidoEnV`, y SHALL exponer `controlCabestrante : DataBusPort` en `BarcazaEstructural` conectado a `CabestranteAutoRecuperacion::controlInput`.

#### Scenario: Direccionalidad y conjugacion de puertos internos de la barcaza
- **WHEN** se inspeccionan las conexiones `c_chasis_cabestrante` y `c_chasis_gancho` en `Modelos/01_barcaza.sysml`
- **THEN** cada conexión MUST unir un puerto emisor (`out item`) con su puerto conjugado (`~`) y mantener compatibilidad con `vistaConexionesBarcaza` y `09_sistema_ugv.sysml`.

#### Scenario: Preparacion del puerto de control remoto del cabestrante
- **WHEN** se inspecciona `BarcazaEstructural` y `CabestranteAutoRecuperacion`
- **THEN** `BarcazaEstructural::controlCabestrante` MUST estar conectado internamente a `cabestranteAutoRecuperacion.controlInput` mediante `DataBusPort` sin modificar archivos ajenos ni compartidos.
