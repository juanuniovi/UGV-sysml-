# Proposal

## Why

Antes de planificar y repartir el trabajo de la Fase 3 (y el cierre de pendientes de Fases 1 y 2), el equipo necesita una asignación oficial y unívoca de cada archivo `.sysml` de `Modelos/`. Actualmente:

- `AGENTS.md` y `openspec/specs/coordinacion-entre-responsables/spec.md` delegan la identificación del responsable exclusivamente en los *issues* de GitHub, pero varios subsistemas (`06_estaciones_control.sysml`, `07_uav_cenital.sysml` y `08_cargas_pago.sysml`) carecen de *issue* de subsistema asignado.
- El panel web de coordinación (`app.js` y `docs/app.js`) conserva un listado obsoleto de 7 personas (incluyendo 2 ex-colaboradores ya no operativos), un login antiguo para Pelayo (`pprguez2005-byte`) y un catálogo `ARCHIVOS_REPOSITORIO` desactualizado (con el antiguo `04_navegacion_control.sysml` y atribuciones contradictorias con la realidad).
- `README.md` y `docs/README.md` no muestran el reparto oficial de responsables por archivo.

## What Changes

1. **Consolidar el equipo operativo en 5 integrantes**: Juan (`@juanuniovi`), José Escobedo (`@josescobedov`), César Bobes (`@cesarbobes`), Eloy Suárez Costales (`@EloySuarezCostales`) y Pelayo Pache Rodríguez (`@PelayoPacheRodriguez`).
2. **Oficializar la tabla de responsables de los 14 archivos `.sysml` de `Modelos/`**:
   - `01_barcaza.sysml` → José Escobedo (`@josescobedov`)
   - `02_tren_rodaje.sysml` → José Escobedo (`@josescobedov`)
   - `03_planta_motriz.sysml` → César Bobes (`@cesarbobes`)
   - `04_1_control.sysml` → Eloy Suárez Costales (`@EloySuarezCostales`)
   - `04_2_navegacion.sysml` → Eloy Suárez Costales (`@EloySuarezCostales`)
   - `04_3_iluminacion.sysml` → Eloy Suárez Costales (`@EloySuarezCostales`)
   - `05_comunicaciones.sysml` → Pelayo Pache Rodríguez (`@PelayoPacheRodriguez`)
   - `06_estaciones_control.sysml` → Juan (`@juanuniovi`)
   - `07_uav_cenital.sysml` → Pelayo Pache Rodríguez (`@PelayoPacheRodriguez`) *(asignado al miembro con menor carga actual —1 archivo de ~5 KB frente a los 2–3 archivos o alta complejidad de Fase 2 del resto— y por acoplamiento directo con el canal relé RF en `05_comunicaciones.sysml`)*
   - `08_cargas_pago.sysml` → Juan (`@juanuniovi`)
   - `00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` y la cabecera de `11_vistas.sysml` → **Compartidos (equipo)**, **sin coordinador de referencia** (manteniendo la excepción de vistas propias por responsable en `11_vistas.sysml`).
3. **Reflejar oficialmente la asignación en todos los documentos y herramientas del repositorio**:
   - `AGENTS.md`: incluir la tabla oficial de responsables de `Modelos/*.sysml` dentro de *«Coordinación entre responsables de subsistema»* y precisar que los archivos compartidos no tienen coordinador de referencia.
   - `openspec/specs/coordinacion-entre-responsables/spec.md`: actualizar la especificación mediante delta `MODIFIED` + `ADDED`.
   - `README.md`: añadir la columna/referencia de responsable oficial en la tabla de estructura de `Modelos/` y corregir el conteo en `docs/README.md`.
   - `app.js` y `docs/app.js`: actualizar `EQUIPO_CANONICO` a los 5 integrantes operativos (corrigiendo el `loginPrincipal` de Pelayo a `PelayoPacheRodriguez` y conservando sus alias previos), actualizar `ARCHIVOS_REPOSITORIO` a los 14 archivos `.sysml` reales con sus responsables oficiales, mostrar los archivos compartidos como *«Compartido (equipo)»* sin atribuirlos a un miembro concreto, y depurar `obtenerTareasPorDefecto()`.
4. **Alineación opcional en GitHub Issues**: dejar preparada (sujeta a confirmación explícita en la fase de aplicación) la creación de *issues* de subsistema en GitHub para `06_estaciones_control.sysml`, `07_uav_cenital.sysml` y `08_cargas_pago.sysml`.

## Capabilities

### New Capabilities
*(Ninguna)*

### Modified Capabilities
- `coordinacion-entre-responsables`: se modifica el requisito `Identificación del responsable de cada archivo` para tomar como fuente oficial la tabla canónica en `AGENTS.md` (alineada con GitHub Issues) y se precisa `Archivos compartidos` para dejar constancia explícita de que los archivos compartidos (`00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, cabecera de `11_vistas.sysml`) pertenecen al equipo sin coordinador de referencia; además se añade un requisito con la asignación nominal oficial vigente de los 14 archivos de `Modelos/`.

## Protección de requisitos y autorización

- **Requisitos del pliego (`RGEN`, `RLT1`, `ROPE`, `RCOM`, `RNAV`)**: no se modifica, añade ni elimina ningún requisito técnico ni ningún archivo de `Modelos/*.sysml`.
- **Requisitos existentes en OpenSpec (`coordinacion-entre-responsables`)**:
  - *Requisito afectado 1*: `Identificación del responsable de cada archivo` (origen: `openspec/specs/coordinacion-entre-responsables/spec.md`). Actualmente establece que la única fuente es el *issue* de GitHub del subsistema. El cambio solicitado incorpora una tabla oficial de responsables en `AGENTS.md` y en la especificación, manteniendo la coherencia con los *issues* de GitHub.
  - *Requisito afectado 2*: `Archivos compartidos` (origen: `openspec/specs/coordinacion-entre-responsables/spec.md`). Se aclara que los archivos compartidos no tienen coordinador de referencia individual, manteniéndose la regla de acuerdo de equipo.
  - *Autorización y justificación*: solicitado por `@juanuniovi` el `2026-11-30` para eliminar ambigüedades antes de abordar la Fase 3. La aplicación de estos cambios queda pendiente de la revisión y aprobación explícita de esta propuesta.

## Fuera de alcance

- No se modifican archivos de `Modelos/*.sysml` ni diagramas SVG.
- No se introducen aún los elementos técnicos de la Fase 3 (`Problema`, `SysReq`, puertos tipados), que se tratarán en cambios posteriores una vez oficializado el reparto.
- No se modifica `openspec/config.yaml`.

## Impact

- `AGENTS.md` (archivo compartido; se edita en la rama dedicada `docs/asignacion-responsables-sysml` para revisión del usuario y acuerdo del equipo antes de integrar en `main`).
- `openspec/specs/coordinacion-entre-responsables/spec.md` (consolidación al archivar el cambio).
- `README.md` y `docs/README.md`.
- `app.js` y `docs/app.js` (manteniendo ambos archivos idénticos).
- Sin cambios en `Modelos/*.sysml`.
