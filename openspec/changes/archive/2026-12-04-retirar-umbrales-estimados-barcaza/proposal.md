# Proposal

## Why

En `Modelos/01_barcaza.sysml`, los requisitos `ReqProteccionCascoEnV` / `SR_EST_03` (`chasis.nivelProteccionSTANAG >= 1`) y `ReqCabestranteAutoRecuperacion` / `SR_EST_04` (`cabestrante.capacidadTiroKN >= 50.0`) arrastran dos umbrales numéricos procedentes de la maqueta inicial que no figuran literalmente en el pliego oficial CDTI. Siguiendo el criterio adoptado por el equipo (`2026-12-04-retirar-moes-estimados-planta-motriz`, `@cesarbobes`) y la rúbrica de trazabilidad de la asignatura (todo valor numérico debe estar justificado por el pliego o por un dimensionado real), se retiran ambos umbrales numéricos estimados de las restricciones de requisitos, conservando los atributos físicos (`nivelProteccionSTANAG` y `capacidadTiroKN`) como medidas sin umbral hasta la selección de catálogo y dimensionado.

## Autorización de modificación de requisitos

- **Requisitos afectados:** `ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`, `SR_EST_03` y `SR_EST_04` (`Modelos/01_barcaza.sysml`), y el requisito «Restricciones verificables de barcaza comun y remolque STANAG 4101» de `openspec/specs/barcaza-chasis/spec.md`.
- **Cambio:** sustituir los umbrales numéricos estimados (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`) por condiciones booleanas verificables fieles al pliego (`chasis.tieneGeometriaCascoEnV` y `cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas`), manteniendo los atributos numéricos sin umbral contractual.
- **Autorización:** José Escobedo (`@josescobedov`), responsable oficial de `Modelos/01_barcaza.sysml`, confirmó explícitamente esta modificación el `2026-12-04`.
- **Justificación:** eliminar cifras estimadas no contractuales sin cálculo ni catálogo previo, evitando penalizaciones de trazabilidad en la rúbrica del curso y alineando la barcaza con el criterio del equipo.
- **Impacto en trazabilidad:** ninguna cláusula del pliego (`RGEN-03`, `RGEN-10`, `RGEN-23`, `RGEN-26`, `RGEN-28`, `RLT1-06`, `RLT1-14`) queda sin cubrir, no se introduce ningún `require constraint { true }`, y todas las subpartes de `BarcazaEstructural` siguen satisfaciendo sus requisitos `Req*` y `SR-EST-*`.

## What Changes

- **Atributos verificables fieles al pliego en `Modelos/01_barcaza.sysml`:**
  - Añadir `attribute tieneGeometriaCascoEnV : Boolean;` en `ChasisProtegidoEnV`, conservando `nivelProteccionSTANAG : Integer` como medida sin umbral contractual hasta el dimensionado.
  - Añadir `attribute esMotorizadoAutoRecuperacion : Boolean;` en `CabestranteAutoRecuperacion`, conservando `capacidadTiroKN : Fuerza` como medida sin umbral contractual hasta la selección de catálogo.
- **Actualización de restricciones y docstrings en `Modelos/01_barcaza.sysml`:**
  - `ReqProteccionCascoEnV` y `SR_EST_03`: `require constraint { chasis.tieneGeometriaCascoEnV }`, retirando la referencia a `>= 1` en sus docstrings.
  - `ReqCabestranteAutoRecuperacion` y `SR_EST_04`: `require constraint { cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas }`, retirando la referencia a `>= 50.0 kN` en sus docstrings.
- **Sin cambios en requisitos con cifras literales del pliego:**
  - `ReqMasaTaraPlataforma` / `SR_EST_01` (`3500.0..7000.0 kg`, `RLT1-06`), `ReqBarcazaComun` / `SR_EST_02` (`RGEN-03`, `RGEN-28`) y `ReqGanchoSTANAG4101` / `SR_EST_05` (`>= 3000.0 kg`, `RGEN-10`, `RLT1-14`) permanecen intactos.

### Fuera de alcance
- No se modifican puertos, conexiones IBD, flujo funcional ni vistas en `Modelos/11_vistas.sysml`.
- No se editan archivos ajenos ni compartidos.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva. -->

### Modified Capabilities
- `barcaza-chasis`: retirar los umbrales numéricos estimados (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`) de `ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`, `SR_EST_03` y `SR_EST_04`, sustituyéndolos por condiciones booleanas verificables fieles al pliego y manteniendo los atributos numéricos como medidas sin umbral hasta dimensionado.

## Impact

- **Archivo propio a modificar (en `opsx-apply`):** `Modelos/01_barcaza.sysml` (responsable: `@josescobedov`).
- **Archivo local de seguimiento (ignorado por Git):** actualizar el guion del Bloque 3A en `plan_personal_fase3_JEV.md`.
- **Requisitos contractuales implicados:** `RGEN-03`, `RGEN-23`, `RGEN-26` (sin introducir ningún rango numérico nuevo; se retiran únicamente cifras estimadas no contractuales).
