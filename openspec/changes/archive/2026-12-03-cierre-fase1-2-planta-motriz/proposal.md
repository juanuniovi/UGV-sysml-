# Proposal

## Why

El Issue #25 pide cerrar las Fases 1 y 2 de `Modelos/03_planta_motriz.sysml` para dejar la planta motriz lista para la Fase 3. Estado de partida (`main`, `6cda64a`):

- No hay ningún `satisfy` en el archivo: `ReqPotenciaMinimaPlataforma` (`RLT1-09`) y `ReqExportacionEnergia` (`RGEN-19`) están definidos pero no satisfechos.
- `ReqExportacionEnergia` tiene `require constraint { true }` y no está rotulado como `[OPCIONAL]`, aunque así figura en el pliego.
- `RGEN-12` (recarga de baterías por motor y frenada) y `RGEN-18` (`[OPCIONAL]`, híbrido enchufable) no están modelados.
- El comentario de la parte `packBateriasTraccion` cita `RGEN-13` para la autonomía eléctrica de 2 h, que es `RGEN-15`.
- La planta no tiene MoEs de subsistema (masa, depósito, potencias) ni flujo funcional del PMS, y `capacidadBateriaKWh` es un `Real` sin magnitud de `TiposBase`.
- El depósito no tiene boca de repostaje: el combustible no tiene entrada desde fuera de la planta.

## Decisiones del autor (2026-12-03)

1. **Modificación de `ReqExportacionEnergia` autorizada** (ver «Autorización de modificación de requisitos»).
2. **Consulta del pliego autorizada** para las cláusulas de la planta motriz (`RGEN-11` a `RGEN-19`, `RLT1-09`).
3. **`RGEN-18` se modela**: toma de recarga externa en la planta.
4. **MoEs con las estimaciones de partida** de la sesión del 2026-11-25, rotuladas como requisitos derivados de diseño interno.
5. **Fuera de alcance, para el dimensionado**: tensión del bus de alta tensión, química de la batería y productos comerciales concretos.
6. **Boca de repostaje incluida** en este cambio.
7. **Correcciones de texto a) y b) aprobadas** (`RGEN-11` como decisión de diseño y cita literal de `RLT1-09`).
8. **Implementación en commits pequeños**, uno por bloque (ver `tasks.md`), en la rama `feat/cierre-fase1-2-planta-motriz`.

## What Changes

Todo en `Modelos/03_planta_motriz.sysml` (archivo del autor) salvo donde se indica:

1. **Correcciones de texto**:
   - Comentario de `packBateriasTraccion`: `RGEN-13` → `RGEN-15` (el `doc` de `PackBateriasTraccion`, que cita `RGEN-13` por el modo eléctrico sigiloso, es correcto y no cambia).
   - `doc` de `MotorCombustionBiocombustible`, para presentar la arquitectura serie como decisión de diseño y no como exigencia de `RGEN-11`; y `doc` de `ReqPotenciaMinimaPlataforma`, con la cita literal de `RLT1-09` (ambos aprobados por el autor el 2026-12-03).
2. **`RGEN-19` y `RLT1-09`**: nuevo atributo `potenciaExportacionKW : Potencia`; `ReqExportacionEnergia` rotulado `[OPCIONAL]` con `require constraint { planta.potenciaExportacionKW >= 120.0 }`; `satisfy` de ambos requisitos en `PlantaMotrizHibrida`.
3. **`RGEN-12`**: nuevo `ReqRecargaBaterias` con atributos booleanos `recargaPorMotorCombustion` y `recargaPorFrenadaRegenerativa`, y su `satisfy`.
4. **`RGEN-18` (`[OPCIONAL]`)**: puerto `entradaRecargaExterna` en `UnidadDistribucionPotencia`, puerto de contorno `powerInputRecargaExterna` en `PlantaMotrizHibrida` con su `binding`, atributo `recargaEnchufable : Boolean`, nuevo `ReqMovilidadHibridaEnchufable` y su `satisfy`.
5. **Boca de repostaje**: puerto `bocaRepostaje : ~PuertoCombustible` en `DepositoCombustible`, puerto de contorno `fuelRefillInlet : ~PuertoCombustible` en `PlantaMotrizHibrida` y su `binding`.
6. **MoEs y requisitos derivados**: atributos `masaSubsistemaKg : Masa`, `capacidadDepositoL : Real`, `potenciaGeneracionKW : Potencia` y `potenciaDescargaBateriaKW : Potencia`; `capacidadBateriaKWh` pasa de `Real` a `Energia`; cinco requisitos derivados de diseño interno con su `satisfy` (ver tabla).
7. **Flujo funcional del PMS**: `action def GenerarYGestionarEnergia` (alineado con `Problema::Func_GenerarYGestionarEnergia`) con las acciones de modo híbrido normal, modo puramente eléctrico, regeneración en frenada, exportación y recarga externa; `perform action` en `PlantaMotrizHibrida`.
8. **Documentación**: `Modelos/plan_desarrollo_planta_motriz.md` se sincroniza con lo anterior.

### Requisitos derivados de diseño interno (punto 6)

Ninguno procede de una cláusula del pliego. Se rotulan en su `doc` como *«Requisito derivado de diseño interno (más restrictivo que el pliego)»* o, si no hay cláusula que restringir, *«Requisito derivado de diseño interno»*, con su justificación:

| Requisito | Restricción | Justificación |
| :--- | :--- | :--- |
| `ReqMasaPlantaMotriz` | `masaSubsistemaKg <= 2500.0` | Presupuesto de masa para respetar la tara de 3.500–7.000 kg (`RLT1-06`) y la masa en orden de misión ≤ 9.000 kg (`RLT1-08`). Estimación: batería 700–1.000 kg, grupo motor-generador, depósito lleno y electrónica de potencia. |
| `ReqCapacidadBateria` | `capacidadBateriaKWh >= 100.0` | Para la autonomía eléctrica de 2 h o 100 km (`RGEN-15`). Estimación de partida 100–150 kWh. |
| `ReqCapacidadDeposito` | `capacidadDepositoL >= 200.0` | Para la autonomía total de 8 h o 400 km (`RGEN-14`). Estimación de partida 200–250 L de HVO. |
| `ReqPotenciaGeneracion` | `potenciaGeneracionKW >= 150.0` | Grupo motor-generador capaz de sostener la propulsión (`RLT1-09`) y la exportación opcional (`RGEN-19`) apoyado por las baterías. Estimación de partida ~150 kW continuos. |
| `ReqPotenciaDescargaBateria` | `potenciaDescargaBateriaKW >= 140.0` | En modo puramente eléctrico (`RGEN-13`) las baterías solas deben poder entregar la potencia total de propulsión (`RLT1-09`). |

Estas cifras son el punto de partida; el cambio de dimensionado las revisará.

## Autorización de modificación de requisitos

Según `AGENTS.md` (Protección de requisitos) y `openspec/config.yaml`:

- **Requisito afectado**: `ReqExportacionEnergia` (`RGEN-19`), en `Modelos/03_planta_motriz.sysml`, y el requisito de OpenSpec «Preservación de requisitos y contorno existentes» de `openspec/specs/planta-motriz/spec.md`, que exige conservar su texto y su restricción.
- **Origen**: pliego, Anexo I, `RGEN-19`: «[OPCIONAL] El sistema de propulsión del vehículo deberá poder exportar energía a otros sistemas externos a la plataforma, con una capacidad de generación de energía de 120 kW, como mínimo.» Confirmado también en la Tabla 7 (Valoración de Opcionales Generales).
- **Condición actual**: `require constraint { true }` (no verificable), sin rótulo `[OPCIONAL]`.
- **Cambio solicitado**: rotular `[OPCIONAL]` y sustituir la restricción por `planta.potenciaExportacionKW >= 120.0`. No relaja el requisito: lo hace verificable con el valor exacto del pliego.
- **Confirmación**: el autor (César) lo confirmó de forma explícita el 2026-12-03 («te confirmo esas dos cosas»), a propuesta del Issue #25.
- **Otros cambios en el mismo requisito de OpenSpec**: el tipo de `capacidadBateriaKWh` pasa de `Real` a `Energia` (especialización compatible, `Energia :> Real`, pedida por el Issue #25). El `doc` de `ReqPotenciaMinimaPlataforma` (`RLT1-09`) pasa a la cita literal del pliego, sin cambiar su restricción `>= 140.0` (confirmado por el autor el 2026-12-03: «mete también a) y b)»).

## Auditoría del pliego (Anexo I, 2026-12-03)

| Cláusula | Texto del pliego | Uso en el cambio |
| :--- | :--- | :--- |
| `RGEN-11` | Propulsión híbrida con pack de baterías, motor eléctrico y motor de combustión interna que pueda utilizar biocombustible 100 %. | Sin cambios de requisito. No impone arquitectura serie. |
| `RGEN-12` | «Las baterías montadas en el UGV deberán ser recargables por medio del motor de combustión interna y a través de la energía regenerada en las frenadas.» | `ReqRecargaBaterias` |
| `RGEN-13` | Modo puramente eléctrico, sin motor de combustión, para operar sigilosamente con firma térmica y acústica reducida. | Acción `operarModoPuramenteElectrico`; justifica `ReqPotenciaDescargaBateria`. |
| `RGEN-14` | Autonomía total ≥ 8 h o 400 km. | Justifica `ReqCapacidadDeposito`. Su requisito vive en `09_sistema_ugv.sysml` y no cambia. |
| `RGEN-15` | Autonomía en modo eléctrico ≥ 2 h o 100 km. | Corrección del comentario; justifica `ReqCapacidadBateria`. Su requisito vive en `09_sistema_ugv.sysml` y no cambia. |
| `RGEN-18` | «[OPCIONAL] … movilidad híbrida enchufable, esto es, la recarga de las baterías tanto por medio del motor de combustión y la regeneración de energía en las frenadas como enchufándolo en puntos de recarga.» | `ReqMovilidadHibridaEnchufable` |
| `RGEN-19` | «[OPCIONAL] … exportar energía a otros sistemas externos a la plataforma, con una capacidad de generación de energía de 120 kW, como mínimo.» | `ReqExportacionEnergia` |
| `RLT1-09` | «La potencia total del sistema de propulsión será de 140 kW (o 190 CV), como mínimo.» | `ReqPotenciaMinimaPlataforma` (restricción `>= 140.0` correcta). |

**Conflictos**: ninguno. Los requisitos derivados son más restrictivos o complementarios, no contradicen el pliego. Ningún otro archivo satisface los requisitos de la planta (comprobado con `grep`), así que los `satisfy` no duplican nada.

## Fuera de alcance

- Tensión del bus de alta tensión, química de la batería y selección de productos comerciales (cambio de dimensionado).
- Valores en las `part def` internas: siguen sin atributos de dimensionado, como exige la spec («Sin dimensionado en esta fase»). Los atributos se añaden solo a `PlantaMotrizHibrida`.
- **Archivos compartidos o ajenos** (`00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, `11_vistas.sysml`): no se editan.
  - `Energia` ya existe en `TiposBase`: el punto del Issue #25 sobre esa magnitud ya está resuelto.
  - No se añade magnitud de volumen a `TiposBase`; `capacidadDepositoL` usa `Real` con la unidad en el nombre, como `parNominalNm` en `02_tren_rodaje.sysml`.
  - Las conexiones de los nuevos puertos de contorno (`powerInputRecargaExterna`, `fuelRefillInlet`) con el exterior de la plataforma y la validación de `09`/`10` que pide el Issue #25 se tratarán con el equipo por comentario o *issue*, solo con la confirmación del autor.
- Trazabilidad `dependency` hacia `Problema` (Fase 3).

## Capabilities

### New Capabilities
- Ninguna.

### Modified Capabilities
- `planta-motriz`: seis requisitos nuevos (ADDED) y uno modificado (MODIFIED: «Preservación de requisitos y contorno existentes»).

## Impact

- `Modelos/03_planta_motriz.sysml`: nuevos puertos, atributos, requisitos, `action def`, `perform` y `satisfy`; cambio de la restricción de `ReqExportacionEnergia`; correcciones de comentarios.
- `Modelos/plan_desarrollo_planta_motriz.md`: sincronización.
- Vistas afectadas (sin editar `11_vistas.sysml`): `vistaRequisitos`, `vistaEstructuraPlantaMotriz`, `vistaConexionesPlantaMotriz` y las vistas de plataforma que muestran los puertos de la planta. Línea base: `spec42 check Modelos` 0 errores y 0 avisos (15 documentos), 25 de 25 vistas renderizadas.
- Validación con el binario de Spec42 de la extensión de VS Code tras cada commit y al final.
