# Proposal

## Why

El cambio `cierre-fase1-2-planta-motriz` (Issue #25, archivado el 2026-12-03) introdujo en `Modelos/03_planta_motriz.sysml` cinco requisitos derivados de diseño interno con umbrales estimados en la sesión del 2026-11-25:

| Requisito | Restricción actual | Motivación citada |
|---|---|---|
| `ReqMasaPlantaMotriz` | `planta.masaSubsistemaKg <= 2500.0` | `RLT1-06`, `RLT1-08` |
| `ReqCapacidadBateria` | `planta.capacidadBateriaKWh >= 100.0` | `RGEN-15` |
| `ReqCapacidadDeposito` | `planta.capacidadDepositoL >= 200.0` | `RGEN-14` |
| `ReqPotenciaGeneracion` | `planta.potenciaGeneracionKW >= 150.0` | `RLT1-09`, `RGEN-19` |
| `ReqPotenciaDescargaBateria` | `planta.potenciaDescargaBateriaKW >= 140.0` | `RGEN-13`, `RLT1-09` |

Ninguno de esos umbrales procede literalmente del pliego. Son estimaciones de partida, sin dimensionado que las respalde. El autor decide que en el modelo solo figuren umbrales tomados del pliego (datos reales). Las estimaciones no deben presentarse como requisitos hasta que el dimensionado las justifique.

## Autorización de modificación de requisitos

- **Requisitos afectados**: los cinco anteriores (origen: `Modelos/03_planta_motriz.sysml`, requisito «MoEs y requisitos derivados de la planta motriz» de `openspec/specs/planta-motriz/spec.md`).
- **Cambio**: se eliminan las cinco `requirement def` y sus cinco `satisfy` en `PlantaMotrizHibrida`.
- **Autorización**: César Bobes (`@cesarbobes`), responsable de `03_planta_motriz.sysml`, la confirmó de forma explícita en la sesión del 2026-12-03. Eligió la opción «quitar requisitos, dejar atributos».
- **Justificación**: son valores estimados, no contractuales. Mantenerlos como requisitos con `satisfy` da por cumplidas cifras que nadie ha verificado.
- **Impacto en trazabilidad**: ninguna cláusula del pliego queda sin cubrir. Las cláusulas que motivaban los derivados se siguen exigiendo en su nivel:
  - `RLT1-09` (≥ 140 kW) sigue en `ReqPotenciaMinimaPlataforma`, satisfecho por `PlantaMotrizHibrida`.
  - `RGEN-19` (≥ 120 kW, opcional) sigue en `ReqExportacionEnergia`.
  - `RGEN-14` y `RGEN-15` siguen en `ReqAutonomiaTotalPlataforma` y `ReqAutonomiaModoElectrico`, satisfechos por `PlataformaUGV` (`09_sistema_ugv.sysml`).
  - `RLT1-06` y `RLT1-08` siguen en la barcaza y en `ReqMasaMaximaOrdenMision` (`PlataformaUGV`).
  - `RGEN-13` sigue en el `doc` de `PackBateriasTraccion` y de `GestionEnergiaPMS`.

## What Changes

Todo en archivos del autor (`03_planta_motriz.sysml` y sus documentos):

1. **`Modelos/03_planta_motriz.sysml`**:
   - Se eliminan `ReqMasaPlantaMotriz`, `ReqCapacidadBateria`, `ReqCapacidadDeposito`, `ReqPotenciaGeneracion` y `ReqPotenciaDescargaBateria`, con el comentario de sección que los agrupa.
   - Se eliminan sus cinco `satisfy` en `PlantaMotrizHibrida`.
   - Se **conservan** los atributos `masaSubsistemaKg : Masa`, `capacidadDepositoL : Real`, `potenciaGeneracionKW : Potencia`, `potenciaDescargaBateriaKW : Potencia` y `capacidadBateriaKWh : Energia`. Pasan a ser medidas sin umbral, que se rellenarán en el dimensionado. Su comentario de sección dirá que no tienen umbral contractual.
2. **`openspec/specs/planta-motriz/spec.md`** (vía delta): se elimina el requisito «MoEs y requisitos derivados de la planta motriz» y se añade «MoEs de la planta motriz sin umbral estimado».
3. **`Modelos/plan_desarrollo_planta_motriz.md`**: la fila de MoEs se actualiza.

## Fuera de alcance

- Los requisitos del pliego (`ReqPotenciaMinimaPlataforma`, `ReqExportacionEnergia`, `ReqRecargaBaterias`, `ReqMovilidadHibridaEnchufable`) no cambian.
- No se buscan en el pliego umbrales nuevos para la planta. Si el dimensionado necesita nuevos requisitos derivados, se propondrán en su propio cambio con su cálculo.
- Puertos, conexiones, vistas y flujo funcional no cambian.
- Archivos ajenos: ninguno. No hay referencias a los cinco requisitos fuera de `03_planta_motriz.sysml`.

## Archivos afectados

- `Modelos/03_planta_motriz.sysml` (César Bobes)
- `Modelos/plan_desarrollo_planta_motriz.md` (César Bobes)
- `openspec/specs/planta-motriz/spec.md` (al archivar)

## Requisitos del pliego relacionados

`RLT1-06`, `RLT1-08`, `RLT1-09`, `RGEN-13`, `RGEN-14`, `RGEN-15`, `RGEN-19`: solo como motivación de los derivados que se eliminan. No se modifica ni se cita de nuevo ningún valor del pliego, así que no hace falta consultar `docs/`.

## Issue relacionado

Issue #25 (sigue abierto). Este cambio ajusta lo que se fusionó con él.
