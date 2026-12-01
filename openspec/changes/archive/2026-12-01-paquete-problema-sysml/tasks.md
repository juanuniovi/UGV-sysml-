# Tasks

## 1. Modelo del Dominio del Problema (`Modelos/00_problema.sysml`)

- [x] 1.1 Crear `Modelos/00_problema.sysml` (`package Problema`) importando únicamente `ScalarValues::*` y `TiposBase::*` e incorporando de forma ligera y concisa: (a) bloque caja negra `SistemaUGV_Problema`, actores/sistemas externos y `ContextoSistemaUGV` con interfaces de alto nivel; (b) 11 `requirement def` (`SN_OPS_01` a `SN_PRO_01`); (c) 8 `use case def` (7 misiones de `Anexo I` §6 + `UC_CicloMision`) y funciones conceptuales `action def Func_*`; (d) 10 subsistemas conceptuales agrupados en `ArquitecturaConceptualUGV`; y (e) 18 `attribute def` (`MOE_01` a `MOE_18`) auditados contra el pliego. Verificar que no contiene `satisfy` ni importaciones a `01`–`10` y que todos los símbolos esperados existen en el nivel superior de `package Problema`.

## 2. Vistas del Dominio del Problema (`Modelos/11_vistas.sysml`)

- [x] 2.1 Añadir al final de `Modelos/11_vistas.sysml` las vistas `vistaContextoProblema` (`InterconnectionView` exponiendo `Problema::ContextoSistemaUGV`) y `vistaArquitecturaConceptual` (`GeneralView` exponiendo `Problema::ArquitecturaConceptualUGV`) mediante nombres cualificados, sin modificar la cabecera de `import` ni las vistas previas; verificar con `git diff Modelos/11_vistas.sysml` que el cambio es estrictamente aditivo al final del archivo.

## 3. Registro como archivo compartido y trazabilidad documental

- [x] 3.1 Incorporar `00_problema.sysml` como **Compartido (equipo)** *(sin coordinador de referencia)* en `AGENTS.md`, `README.md` y `docs/README.md` (actualizando el conteo de 14 a 15 archivos `.sysml`) y actualizar el estado del entregable en `docs/plan_cierre_fases_1_2.md` y `entregables/Fase1/analisis_necesidad_UGV.md` (§7); verificar coincidencia 1:1 de los 15 archivos.
- [x] 3.2 Añadir `Modelos/00_problema.sysml` (`autorId: "equipo"`) a `ARCHIVOS_REPOSITORIO` en `app.js`, sincronizar `docs/app.js` y verificar sintaxis con `node --check app.js` y paridad exacta con `diff -q app.js docs/app.js`.

## 4. Validación final (OpenSpec y Spec42)

- [x] 4.1 Ejecutar `openspec validate paquete-problema-sysml --strict` y verificar 0 errores y 0 avisos en los artefactos de OpenSpec, más verificación cruzada de los 15 archivos `.sysml` entre `Modelos/`, `AGENTS.md`, `README.md`, `app.js` y `docs/app.js`.
- [x] 4.2 Validar el modelo completo y todas sus vistas en Spec42 (`spec42 check Modelos` con 0 errores y 0 avisos + `spec42 diagram Modelos --view <vista>` para todas las vistas incluidas las 2 nuevas); si `spec42` no está disponible en el entorno del agente, documentar explícitamente la validación pendiente para ejecución local del autor antes de archivar/integrar. *(Excepción documentada el 2026-12-01: CLI `spec42` no disponible en `PATH` — `command not found: spec42`; auditoría estática y balanceo de sintaxis superados; validación en la extensión VS Code/Spec42 pendiente de confirmación local del autor antes de fusionar en `main`.)*

## Workflow follow-up

- Ejecutar `spec42 check Modelos` y renderizar todas las vistas si quedó pendiente por entorno.
- Archivar el cambio con `opsx-archive` una vez verificado en Spec42, consolidando `openspec/specs/dominio-del-problema/spec.md` y `openspec/specs/coordinacion-entre-responsables/spec.md`.
- Continuar el Issue `#23` con el tercer bloque (saneamiento consensuado de `00_tipos_base.sysml`, `09_sistema_ugv.sysml` y `10_comportamiento.sysml`).
