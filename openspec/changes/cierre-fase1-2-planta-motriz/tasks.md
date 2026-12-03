# Tasks

Cada bloque es un commit pequeño con mensaje de una línea. Tras cada uno, `spec42 check Modelos` con 0 errores y 0 avisos.

## 0. Propuesta

- [x] 0.1 Commit de los artefactos de OpenSpec aprobados.

## 1. Correcciones de texto

- [x] 1.1 Comentario de `packBateriasTraccion`: `RGEN-13` → `RGEN-15`.
- [x] 1.2 `doc` de `MotorCombustionBiocombustible` (serie como decisión de diseño) y `doc` de `ReqPotenciaMinimaPlataforma` (cita literal de `RLT1-09`).

## 2. `RGEN-19` y `RLT1-09`

- [x] 2.1 Atributo `potenciaExportacionKW : Potencia` en `PlantaMotrizHibrida`.
- [x] 2.2 `ReqExportacionEnergia`: rótulo `[OPCIONAL]` y restricción `planta.potenciaExportacionKW >= 120.0`.
- [x] 2.3 `satisfy requirement : ReqPotenciaMinimaPlataforma;` y `satisfy requirement : ReqExportacionEnergia;` en `PlantaMotrizHibrida`.

## 3. `RGEN-12`

- [ ] 3.1 Atributos `recargaPorMotorCombustion` y `recargaPorFrenadaRegenerativa : Boolean`, `ReqRecargaBaterias` y su `satisfy`.

## 4. `RGEN-18`

- [ ] 4.1 Puerto `entradaRecargaExterna` en `UnidadDistribucionPotencia`, puerto de contorno `powerInputRecargaExterna` y `binding b_entrada_recarga_externa`.
- [ ] 4.2 Atributo `recargaEnchufable : Boolean`, `ReqMovilidadHibridaEnchufable` (`[OPCIONAL]`) y su `satisfy`.

## 5. Boca de repostaje

- [ ] 5.1 Puerto `bocaRepostaje : ~PuertoCombustible` en `DepositoCombustible`, puerto de contorno `fuelRefillInlet` y `binding b_boca_repostaje`.

## 6. MoEs y requisitos derivados

- [ ] 6.1 Comprobar con `grep -rn capacidadBateriaKWh Modelos` que no se usa fuera de `03_planta_motriz.sysml`.
- [ ] 6.2 Atributos `masaSubsistemaKg`, `capacidadDepositoL`, `potenciaGeneracionKW`, `potenciaDescargaBateriaKW`; `capacidadBateriaKWh` a `Energia`.
- [ ] 6.3 Requisitos derivados `ReqMasaPlantaMotriz`, `ReqCapacidadBateria`, `ReqCapacidadDeposito`, `ReqPotenciaGeneracion` y `ReqPotenciaDescargaBateria`, rotulados como derivados de diseño interno, y sus `satisfy`.

## 7. Flujo funcional del PMS

- [ ] 7.1 `action def GenerarYGestionarEnergia` con sus cinco acciones y `perform action gestionarEnergia` en `PlantaMotrizHibrida`.

## 8. Documentación y verificación final

- [ ] 8.1 Sincronizar `Modelos/plan_desarrollo_planta_motriz.md`.
- [ ] 8.2 `grep -rn "satisfy" Modelos`: cada requisito de la planta satisfecho una sola vez.
- [ ] 8.3 `spec42 check Modelos` y renderizado de las 25 vistas; comparar con la línea base y justificar los cambios.
- [ ] 8.4 `git diff main --stat`: solo `03_planta_motriz.sysml`, `plan_desarrollo_planta_motriz.md` y los artefactos del cambio.
- [ ] 8.5 `openspec validate cierre-fase1-2-planta-motriz`.

## Workflow follow-up

- Redactar para el equipo (comentario o *issue*, solo con confirmación del autor) la conexión de `powerInputRecargaExterna` y `fuelRefillInlet` en `09_sistema_ugv.sysml` y la revisión de `09`/`10` que pide el Issue #25.
- `opsx-archive`, merge en `main`, `push` y cierre del Issue #25, con confirmación del autor.
