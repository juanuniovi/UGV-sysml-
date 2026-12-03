# Tasks

## 1. Línea base

- [ ] 1.1 En `main`, guardar la salida JSON de las 25 vistas (`spec42 diagram Modelos --view <vista> --format json`) fuera del repositorio.

## 2. Modelo (`Modelos/03_planta_motriz.sysml`)

- [ ] 2.1 Eliminar las `requirement def` `ReqMasaPlantaMotriz`, `ReqCapacidadBateria`, `ReqCapacidadDeposito`, `ReqPotenciaGeneracion` y `ReqPotenciaDescargaBateria`, y el comentario de sección que las agrupa.
- [ ] 2.2 Eliminar sus cinco `satisfy` en `PlantaMotrizHibrida`.
- [ ] 2.3 Cambiar el comentario de las MoEs para indicar que son medidas sin umbral, pendientes del dimensionado. Los atributos no cambian.
- [ ] 2.4 Comprobar con `grep` que no queda ninguna referencia a los cinco requisitos en `Modelos/`.

## 3. Documentación

- [ ] 3.1 Actualizar la fila de MoEs de `Modelos/plan_desarrollo_planta_motriz.md`.

## 4. Verificación

- [ ] 4.1 `spec42 check Modelos`: 0 errores y 0 avisos.
- [ ] 4.2 `spec42 diagram Modelos`: deben salir las mismas 25 vistas, y todas deben renderizarse sin error.
- [ ] 4.3 Comparar con la línea base. Solo debe cambiar `vistaRequisitos` (y cualquier vista que muestre requisitos de la planta). Justificar cada diferencia.
- [ ] 4.4 Comprobar que los `satisfy` de `RLT1-09`, `RGEN-19`, `RGEN-12` y `RGEN-18` siguen sin cambios.
- [ ] 4.5 `openspec validate retirar-moes-estimados-planta-motriz` sin errores.

## 5. Cierre

- [ ] 5.1 Archivar el cambio (`opsx-archive`).
- [ ] 5.2 Preguntar al autor si quiere fusionar en `main`, hacer `push` y borrar la rama.
