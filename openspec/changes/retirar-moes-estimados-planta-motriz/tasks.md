# Tasks

## 1. Línea base

- [x] 1.1 En `main`, guardar la salida JSON de las 25 vistas (`spec42 diagram Modelos --view <vista> --format json`) fuera del repositorio.

## 2. Modelo (`Modelos/03_planta_motriz.sysml`)

- [x] 2.1 Eliminar las `requirement def` `ReqMasaPlantaMotriz`, `ReqCapacidadBateria`, `ReqCapacidadDeposito`, `ReqPotenciaGeneracion` y `ReqPotenciaDescargaBateria`, y el comentario de sección que las agrupa.
- [x] 2.2 Eliminar sus cinco `satisfy` en `PlantaMotrizHibrida`.
- [x] 2.3 Cambiar el comentario de las MoEs para indicar que son medidas sin umbral, pendientes del dimensionado. Los atributos no cambian.
- [x] 2.4 Comprobar con `grep` que no queda ninguna referencia a los cinco requisitos en `Modelos/`.

## 3. Documentación

- [x] 3.1 Actualizar la fila de MoEs de `Modelos/plan_desarrollo_planta_motriz.md`.

## 4. Verificación

- [x] 4.1 `spec42 check Modelos`: 0 errores y 0 avisos.
- [x] 4.2 `spec42 diagram Modelos`: deben salir las mismas 25 vistas, y todas deben renderizarse sin error.
- [x] 4.3 Comparar con la línea base. Solo debe cambiar `vistaRequisitos` (y cualquier vista que muestre requisitos de la planta). Justificar cada diferencia.
- [x] 4.4 Comprobar que los `satisfy` de `RLT1-09`, `RGEN-19`, `RGEN-12` y `RGEN-18` siguen sin cambios.
- [x] 4.5 `openspec validate retirar-moes-estimados-planta-motriz` sin errores.

## Registro de validación (2026-12-04)

- `spec42 check Modelos` (Spec42 0.61.1): 15 documentos, 0 errores, 0 avisos, 0 info.
- `spec42 diagram Modelos`: 25 vistas, todas renderizadas (código de salida 0).
- Comparación JSON con la línea base (ignorando `modelDigest`): 24 vistas idénticas. Solo cambia `vistaRequisitos`, que deja de mostrar los cinco requisitos retirados; no se añade nada.
- `grep` en `Modelos/`: ninguna referencia a los cinco requisitos.
- `git diff main -- Modelos`: los `satisfy` y las definiciones de `RLT1-09`, `RGEN-19`, `RGEN-12` y `RGEN-18` no cambian.
- `openspec validate retirar-moes-estimados-planta-motriz`: válido.

## 5. Cierre

- [ ] 5.1 Archivar el cambio (`opsx-archive`).
- [ ] 5.2 Preguntar al autor si quiere fusionar en `main`, hacer `push` y borrar la rama.
