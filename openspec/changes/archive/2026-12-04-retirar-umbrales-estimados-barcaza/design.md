# Design

## Context

`Modelos/01_barcaza.sysml` mantiene actualmente dos umbrales numéricos estimados (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`) tanto en los requisitos de Fase 1–2 (`ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`) como en los de Fase 3 (`SR_EST_03`, `SR_EST_04`). Tras el ajuste de criterio en `03_planta_motriz.sysml` (`a2d82e0`) y con autorización expresa del responsable `@josescobedov`, se sustituyen esos umbrales estimados por propiedades booleanas verificables fieles al pliego.

## Goals / Non-Goals

**Goals:**
- Retirar `nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0` de las restricciones y docstrings de `ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`, `SR_EST_03` y `SR_EST_04`.
- Mantener 0 ocurrencias de `require constraint { true }` mediante los atributos `tieneGeometriaCascoEnV : Boolean` y `esMotorizadoAutoRecuperacion : Boolean`.
- Conservar `nivelProteccionSTANAG : Integer` y `capacidadTiroKN : Fuerza` como atributos de medida sin umbral contractual (documentados para su futuro dimensionado/catálogo).
- Mantener intactas todas las cifras literales del pliego (`3500..7000 kg`, `>= 3000 kg`), todas las relaciones `dependency` y `satisfy`, y **0 errores / 0 avisos** en Spec42.

**Non-Goals:**
- Modificar puertos, conexiones IBD, vistas o archivos fuera de `Modelos/01_barcaza.sysml`.

## Decisions

1. **Mantener las restricciones verificables sin caer en `{ true }`:**
   - **Decisión:** En lugar de eliminar `SR_EST_03` y `SR_EST_04` (lo que dejaría a `chasisProtegidoEnV` y `cabestranteAutoRecuperacion` sin satisfacer ningún `SR-*` de Fase 3), se conservan ambos requisitos verificando las propiedades cualitativas exigidas por el pliego (`tieneGeometriaCascoEnV`, `esMotorizadoAutoRecuperacion`, `incluyePuntosEslingas`).
   - **Motivo:** Cumple simultáneamente la comprobación final de Fase 3 (*toda subparte satisface al menos un `SR-*`*), el criterio de 0 `{ true }` y la regla de la rúbrica de 0 cifras numéricas sin referencia contractual.

2. **Conservación de atributos numéricos sin umbral:**
   - Se mantienen `nivelProteccionSTANAG : Integer` y `capacidadTiroKN : Fuerza` con comentario explícito indicando que son medidas sin umbral contractual a concretar en el estudio de catálogo/dimensionado.

## Risks / Trade-offs

- **Ningún riesgo de ruptura externa:** ningún otro archivo de `Modelos/*.sysml` referencia las expresiones internas de `ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`, `SR_EST_03` o `SR_EST_04`. Se validará con `spec42 check Modelos` y renderizado de las vistas afectadas.
