# Tasks

## 1. Requisitos `SR-EST-01..05` y trazabilidad `dependency` en `Modelos/01_barcaza.sysml`

- [x] 1.1 Añadir `private import Problema::*;` y `requirement def SysReq` local (`pliego`, `prioridad`, `verificacion`) en `Modelos/01_barcaza.sysml`, conservando intactos los 5 `requirement def Req*` existentes.
- [x] 1.2 Declarar `SR_EST_01` a `SR_EST_05` (`<'SR-EST-01'>`..`<'SR-EST-05'>`) con texto `shall`, `pliego`, `prioridad`, `verificacion` y `require constraint` verificables, rotulando expresamente los umbrales derivados de diseño interno (`SR-EST-03` y `SR-EST-04`).
- [x] 1.3 Añadir las relaciones `dependency` de derivación única (`Problema::SN_*`), refinamiento (`Problema::MOE_*` / `Func_SoportarYProteger`) y procedencia lógica (`dependency from BarcazaEstructural to Problema::SubsistemaEstructuralConceptual`).
- [x] 1.4 Añadir las cláusulas `satisfy` únicas para `SR_EST_01` a `SR_EST_05` en `BarcazaEstructural` cubriendo la barcaza y sus 3 subcomponentes (`chasisProtegidoEnV`, `cabestranteAutoRecuperacion`, `ganchoRemolqueSTANAG4101`).

## 2. Validación con Spec42 y actualización del plan personal

- [x] 2.1 Ejecutar `spec42 check Modelos` y verificar **0 errores y 0 avisos**.
- [x] 2.2 Ejecutar `spec42 diagram Modelos --view <vista>` sobre `vistaRequisitos`, `vistaEstructuraBarcaza`, `vistaConexionesBarcaza`, `vistaConexionesBarcazaRodaje` y comprobar que todas las vistas declaradas en `Modelos/11_vistas.sysml` renderizan sin fallos.
- [x] 2.3 Actualizar el estado del Bloque 3A en `plan_personal_fase3_JEV.md` (archivo local ignorado por Git).

## Workflow follow-up

- Revisar el resultado del Bloque 3A con el usuario y archivar (`opsx-archive`) antes de pasar a las preguntas de diseño del Bloque 3B.
