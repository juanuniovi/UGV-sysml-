# Tasks

## 1. Actualización de atributos y requisitos en `Modelos/01_barcaza.sysml`

- [x] 1.1 Añadir `tieneGeometriaCascoEnV : Boolean` en `ChasisProtegidoEnV` y `esMotorizadoAutoRecuperacion : Boolean` en `CabestranteAutoRecuperacion`, documentando `nivelProteccionSTANAG` y `capacidadTiroKN` como medidas sin umbral contractual hasta dimensionado/catálogo.
- [x] 1.2 Actualizar `ReqProteccionCascoEnV`, `ReqCabestranteAutoRecuperacion`, `SR_EST_03` y `SR_EST_04` para retirar los umbrales estimados (`>= 1` y `>= 50.0`) y sustituirlos por `chasis.tieneGeometriaCascoEnV` y `cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas`, verificando 0 ocurrencias de `require constraint { true }` y que `SR_EST_01`, `SR_EST_02` y `SR_EST_05` permanecen intactos.

## 2. Validación con Spec42 y actualización del plan personal

- [x] 2.1 Ejecutar `spec42 check Modelos` y verificar **0 errores y 0 avisos**.
- [x] 2.2 Renderizar con Spec42 `vistaRequisitos`, `vistaEstructuraBarcaza` y `vistaConexionesBarcaza`, verificando que renderizan sin fallos.
- [x] 2.3 Actualizar el guion del Bloque 3A en `plan_personal_fase3_JEV.md` (ignorado por Git) retirando las cifras `>= 1` y `>= 50 kN`.

## Workflow follow-up

- Revisar el cambio con el usuario, archivar (`opsx-archive`) y, tras su confirmación, integrar en `main` y borrar la rama temporal.
