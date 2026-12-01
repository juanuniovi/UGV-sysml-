## ADDED Requirements

### Requirement: Arquitectura lógica de 8 cámaras en SubsistemaCamaras (RGEN-20, RGEN-22)
El paquete `SubsistemaNavegacion` en `Modelos/04_2_navegacion.sysml` SHALL detallar `SubsistemaCamaras` con 8 cámaras lógicas: 2 laterales (`camaraLateralIzquierda`, `camaraLateralDerecha`), 2 térmicas (`camaraTermicaDelantera`, `camaraTermicaTrasera`) y 4 ópticas en esquina (`camaraEsquinaDelanteraIzquierda`, `camaraEsquinaDelanteraDerecha`, `camaraEsquinaTraseraIzquierda`, `camaraEsquinaTraseraDerecha`) para visión 360° en profundidad.

#### Scenario: Composición lógica de 8 cámaras en SubsistemaCamaras
- **WHEN** se inspecciona `SubsistemaNavegacion::SubsistemaCamaras`
- **THEN** contiene 2 instancias de `CamaraLateralImplementos`, 2 instancias de `CamaraTermicaNocturna` (delantera y trasera) y 4 instancias de `CamaraOpticaEsquina` (una por esquina del UGV), con trazabilidad `dependency` hacia los bloques conceptuales de Fase 1

### Requirement: Puertos, flujos tipados y conexiones de las 8 cámaras
Cada cámara lógica en `SubsistemaCamaras` SHALL exponer puertos tipados con flujo, unidad y dirección explícitos (`puertoVideo : PuertoVideoOptico`, `salidaVideoComms : DataBusPort` y `powerInput : ElectricalPowerPort`), enlazando las 4 cámaras de esquina y las 2 laterales con `salidaOptica`, las 2 térmicas con `salidaTermica`, y las 8 cámaras con `salidaVideoTeleoperacion`.

#### Scenario: Flujos y conexiones internas de SubsistemaCamaras
- **WHEN** se inspeccionan los puertos y enlaces de `SubsistemaCamaras`
- **THEN** `DatosVideoCamaras` define tipo, resolución/tasa y unidad explícita, `SubsistemaCamaras` expone `powerInput : ElectricalPowerPort` distribuido a las 8 cámaras, y todas las salidas quedan conectadas a `salidaOptica`, `salidaTermica` y `salidaVideoTeleoperacion`

### Requirement: Requisitos de sistema verificables SR-CAM trazados a Fase 1
El paquete `SubsistemaNavegacion` SHALL definir `SysReq` localmente y formalizar requisitos `SR-CAM-* : SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`), `require constraint` verificable, `dependency` de derivación 1:1 hacia una necesidad de Fase 1, `dependency` de refinamiento hacia elementos del problema y `satisfy` único en `SubsistemaCamaras`.

#### Scenario: Verificabilidad y trazabilidad de requisitos SR-CAM-*
- **WHEN** se inspeccionan los requisitos `SR-CAM-*` en `SubsistemaNavegacion`
- **THEN** cada `SR-CAM-*` declara `pliego`, `prioridad`, `verificacion`, una restricción cuantitativa sobre atributos tipados de `SubsistemaCamaras`, una única dependencia de derivación hacia `ReqConcienciaSituacionalVisionSensores` (`RGEN-22`) o `ReqConscienciaSituacionalIluminacion360` (`RGEN-20`), al menos una dependencia de refinamiento y una única cláusula `satisfy` en `SubsistemaCamaras`
