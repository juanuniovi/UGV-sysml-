# Proposal

## Why

El Issue #31 (abierto por el responsable de la barcaza, asignado a César como responsable de la planta motriz) señala que `SubsistemaBarcaza::BarcazaEstructural` integra un `CabestranteAutoRecuperacion` motorizado (`RGEN-23`, `RGEN-26`) y expone para él el puerto `powerInputCabestrante : ElectricalPowerPort`, pero en `PlataformaUGV` ese puerto no recibe ningún enlace eléctrico. El cabestrante queda modelado sin fuente de energía.

El issue pide al responsable de la planta motriz decidir qué salida de `PlantaMotrizHibrida` lo alimenta: un puerto dedicado o uno de los buses existentes (`powerOutputAvionics` / `powerOutputPayload`). La conexión en `Modelos/09_sistema_ugv.sysml` (archivo compartido) se acordará después con el equipo.

## Decisión del responsable (2026-12-03)

El autor (César) eligió de forma explícita:

1. **Puerto auxiliar dedicado**: nueva salida `salidaAuxiliar` en `UnidadDistribucionPotencia` (bus de alta tensión) y nuevo puerto de contorno `powerOutputAuxiliar` en `PlantaMotrizHibrida`, enlazados entre sí.
   - Se descarta `powerOutputAvionics`: es el bus de baja tensión que alimenta control, navegación, comunicaciones e iluminación; un cabestrante de ≥ 50 kN introduce picos de varios kW que comprometerían la aviónica.
   - Se descarta `powerOutputPayload`: sale del módulo de exportación pensado para consumidores externos (`RGEN-19`); el cabestrante es una carga interna del vehículo y consumiría el margen de exportación.
2. **Solo estructura en este cambio**: el puerto y su enlace interno se documentan como salida de alta tensión, sin atributos de tensión ni potencia. Se respeta el requisito vigente «Sin dimensionado en esta fase» de la especificación `planta-motriz`; el dimensionado se hará en un cambio posterior (Issue #25 o fase de dimensionado).

## What Changes

- `Modelos/03_planta_motriz.sysml` (archivo del autor):
  - `UnidadDistribucionPotencia`: se añade el puerto `salidaAuxiliar : ElectricalPowerPort` y se amplía su `doc` para citar la salida auxiliar hacia el cabestrante.
  - `PlantaMotrizHibrida`: se añade el puerto de contorno `powerOutputAuxiliar : ElectricalPowerPort` y el enlace `binding b_salida_auxiliar bind powerOutputAuxiliar = distribucionPotencia.salidaAuxiliar;`, con comentario de trazabilidad a `RGEN-23`/`RGEN-26` e Issue #31.
  - No se modifica ningún otro puerto, parte, conexión, atributo ni requisito.
- `Modelos/plan_desarrollo_planta_motriz.md` (documento personal del autor): se añade `powerOutputAuxiliar` a la tabla de puertos de contorno y se anota que su conexión en `09_sistema_ugv.sysml` está pendiente del acuerdo del equipo (Issue #31).
- `openspec/specs/planta-motriz`: un requisito nuevo (ADDED). No hay requisitos MODIFIED ni REMOVED.

## Fuera de alcance

- **Conexión en `Modelos/09_sistema_ugv.sysml`** (archivo compartido): `connection c_power_cabestrante connect plantaMotriz.powerOutputAuxiliar to barcaza.powerInputCabestrante;` dentro de `PlataformaUGV`. Según `AGENTS.md` (Coordinación entre responsables), no se edita aquí: se propondrá en un comentario en el Issue #31, que solo se publicará con la confirmación del autor.
- Dimensionado de tensión y potencia de la salida auxiliar y del consumo del cabestrante (`potenciaConsumoKW`, en `01_barcaza.sysml`, archivo ajeno).
- Cualquier cambio en `01_barcaza.sysml`: el puerto `powerInputCabestrante` ya existe y es correcto.
- Nuevas vistas o cambios en `11_vistas.sysml`: `vistaConexionesPlantaMotriz` y `vistaEstructuraPlantaMotriz` exponen `PlantaMotrizHibrida` y `SubsistemaPlantaMotriz::*`, así que el nuevo puerto y el enlace aparecen sin tocar las vistas.
- El resto del Issue #25 (satisfy, RGEN-12/18/19, MoEs), que irá en su propia rama.

## Dependencias con otros responsables

- **Issue #31** (abierto por el responsable de `01_barcaza.sysml`): la conexión final en `09_sistema_ugv.sysml` queda pendiente del acuerdo del equipo. No hay tareas sobre archivos ajenos en `tasks.md`.

## Requisitos del pliego relacionados

| Identificador | Relación con el cambio |
| :--- | :--- |
| `RGEN-23`, `RGEN-26` | Autorrecuperación mediante cabestrante motorizado. Se citan solo como trazabilidad en comentarios; los formaliza y satisface `ReqCabestranteAutoRecuperacion` en `01_barcaza.sysml` (archivo ajeno), que no cambia. |
| Requisito derivado de diseño interno (`capacidadTiroKN >= 50.0`) | Del responsable de la barcaza; justifica que el cabestrante sea una carga de potencia que no debe ir por la aviónica. No cambia. |
| `RLT1-09` | El `doc` de `UnidadDistribucionPotencia` ya lo cita; se conserva. `ReqPotenciaMinimaPlataforma` no cambia. |
| `RGEN-19` | Motivo para no usar la exportación. `ReqExportacionEnergia` no cambia. |

**Conflictos**: ninguno. No se modifica, relaja ni elimina ningún requisito vigente. El requisito de la spec «Preservación de requisitos y contorno existentes» exige conservar intactos los puertos de contorno existentes: se añade uno nuevo sin alterar los cinco actuales.

**Auditoría del pliego**: el cambio no formaliza, modifica ni consolida ningún valor numérico ni cita literal de requisitos del pliego (solo menciona `RGEN-23`/`RGEN-26` como trazabilidad en comentarios, igual que ya hace `01_barcaza.sysml`). Por eso no se consulta `docs/`. La auditoría de `RGEN-23`/`RGEN-26` corresponde al responsable de la barcaza.

## Capabilities

### New Capabilities
- Ninguna.

### Modified Capabilities
- `planta-motriz`: se añade el requisito «Salida auxiliar de potencia para el cabestrante de autorrecuperación» (ADDED).

## Impact

- `Modelos/03_planta_motriz.sysml`: +3 líneas aproximadamente (un puerto en `UnidadDistribucionPotencia`, un puerto y un `binding` en `PlantaMotrizHibrida`) y una ampliación del `doc` de `UnidadDistribucionPotencia`.
- `Modelos/plan_desarrollo_planta_motriz.md`: actualización de la tabla de puertos.
- Vistas: `vistaConexionesPlantaMotriz` y `vistaEstructuraPlantaMotriz` mostrarán el nuevo puerto; el resto no debe cambiar. Línea base del 2026-12-03 en esta rama: `spec42 check Modelos` con 0 errores y 0 avisos (15 documentos) y 25 de 25 vistas renderizadas.
- Sin cambios: `00_tipos_base.sysml`, `01_barcaza.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, `11_vistas.sysml` y los archivos de otros compañeros.
- Validación: binario de Spec42 de la extensión de VS Code (`spec42 check Modelos`, `spec42 diagram Modelos` y `--view` para cada vista).
