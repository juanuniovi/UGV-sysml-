# Plan de Cierre de Fases 1 y 2 (Previo a Fase 3)

> **Estado:** Aprobado el `2026-11-30` — Sincronizado con GitHub Issues (`#23`–`#28`) y la tabla oficial de responsables de [`AGENTS.md`](../AGENTS.md).

## Objetivo

Completar los elementos del **Dominio del Problema (Fase 1: Black Box / Contexto y Fase 2: CONOPS / Análisis Funcional)** y sanear las deudas técnicas actuales de los subsistemas antes de iniciar la **Fase 3 (Diseño de la Solución: requisitos `SR-` y arquitectura lógica LSA)**, de modo que cada requisito `SR-` y cada subsistema lógico disponga de su trazabilidad `dependency` completa hacia el problema.

---

## Resumen de tareas e *issues* asignados

| Issue | Responsable | Archivos / Ámbito | Resumen de entregables |
| :--- | :--- | :--- | :--- |
| **[#23](https://github.com/juanuniovi/UGV-sysml-/issues/23)** | Equipo *(impulsa `@juanuniovi`)* | [`entregables/Fase1/analisis_necesidad_UGV.md`](../entregables/Fase1/analisis_necesidad_UGV.md), [`Modelos/00_problema.sysml`](../Modelos/00_problema.sysml), [`00_tipos_base.sysml`](../Modelos/00_tipos_base.sysml), [`09_sistema_ugv.sysml`](../Modelos/09_sistema_ugv.sysml), [`10_comportamiento.sysml`](../Modelos/10_comportamiento.sysml) | **Completado** (3/3 bloques): ficha de necesidad consolidada, paquete `Problema` creado y saneamiento de `00_tipos_base` (+5 magnitudes), `09_sistema_ugv` (`or` en `RGEN-14/15`, 0 `{ true }`) y `10_comportamiento` (`ModoFueraDeLinea` y 3 ejes ortogonales `RPVyA-01`). |
| **[#24](https://github.com/juanuniovi/UGV-sysml-/issues/24)** | José Escobedo (`@josescobedov`) | `01_barcaza.sysml`, `02_tren_rodaje.sysml`, vistas propias en `11_vistas.sysml` | Atributos físicos y MoEs de subsistema, sustitución de `require constraint { true }` (`RGEN-03`, `RGEN-10`, `RLT1-01`, `RLT1-03`), conexiones internas IBD y flujo funcional de *Movilidad y Soporte Estructural*. |
| **[#25](https://github.com/juanuniovi/UGV-sysml-/issues/25)** | César Bobes (`@cesarbobes`) | `03_planta_motriz.sysml` *(en coordinación con `#4`)* | Cláusulas `satisfy` faltantes (`RLT1-09`, `RGEN-19` `[OPCIONAL]` verificable), incorporación de `RGEN-12` y `RGEN-18` `[OPCIONAL]`, corrección `RGEN-13` → `RGEN-15`, MoEs y propuesta al bloque común (`Energia`, `09`/`10`). |
| **[#26](https://github.com/juanuniovi/UGV-sysml-/issues/26)** | Eloy Suárez Costales (`@EloySuarezCostales`) | `04_1_control.sysml`, `04_2_navegacion.sysml`, `04_3_iluminacion.sysml`, `README.md` | Sustitución de los 8 `require constraint { true }` por condiciones verificables, MoEs de aviónica/GNC, flujos funcionales de *Teleoperación / Navegación Autónoma / Detect & Avoid* y retirada de referencias residuales a `SistemaVisionComputador` en `README.md`. |
| **[#27](https://github.com/juanuniovi/UGV-sysml-/issues/27)** | Pelayo Pache Rodríguez (`@PelayoPacheRodriguez`) | `05_comunicaciones.sysml`, `07_uav_cenital.sysml`, vistas propias en `11_vistas.sysml` *(y cierre `#22`)* | Sustitución de los 5 `require constraint { true }` en `05`, cierre de enlaces internos IBD (`Canal4` y buses), cierre de `#22`; tipado completo de `07_uav_cenital.sysml`, conexiones internas, requisitos con `satisfy`, MoEs, vista propia y flujo funcional *PACE + Relé UAV*. |
| **[#28](https://github.com/juanuniovi/UGV-sysml-/issues/28)** | Juan (`@juanuniovi`) | `06_estaciones_control.sysml`, 3 vistas propias en `11_vistas.sysml`, `entregables/estaciones-control/` | **Completado** (cerrado con Estaciones de Control): tipado completo (0 partes sin tipo), CPT compacta de 3 bloques, conexión `RGEN-09` en PMP y CPT, 6 requisitos verificables con `satisfy` único, MoEs, 3 vistas propias y presentación visual. |
| **[#30](https://github.com/juanuniovi/UGV-sysml-/issues/30)** | Juan (`@juanuniovi`) | `08_cargas_pago.sysml`, vista propia en `11_vistas.sysml`, `entregables/cargas-pago/` | **Completado** (desglose del `#28` para Cargas de Pago): `satisfy` único en `ReqMasaMaximaModulo` (`RLT1-07`), arquitectura caja negra minimalista fiel al pliego (`Modulo_ISTAR` `CP-05`, `Modulo_Logistico` `CP-07` `0` W y `Modulo_MEDEVAC` `CP-08`, sin subcomponentes no exigidos), requisitos verificables `RGEN-28` y `RLT1-13`, MoEs, `vistaEstructuraCargasPago` y presentación visual. |

---

## Criterios comunes de aceptación antes de pasar a Fase 3

1. **Rama dedicada y flujo OpenSpec:** cada responsable trabaja en su propia rama mediante `opsx-propose` → revisión → `opsx-apply` → `opsx-archive`.
2. **Respeto de responsabilidades:** ningún cambio edita archivos ajenos ni compartidos sin *issue* previo y acuerdo del responsable/equipo (`AGENTS.md`).
3. **Calidad del modelo:** 0 requisitos con `require constraint { true }` sin justificación expresa, satisfacción única (`satisfy`) para cada requisito y cobertura mínima de ≥ 1 requisito por subsistema.
4. **Validación Spec42:** `spec42 check Modelos` con **0 errores y 0 avisos**, y renderizado verificado del 100 % de las vistas declaradas en `Modelos/11_vistas.sysml`.
