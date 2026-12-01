# Proposal

## Why

Como segundo entregable del Issue `#23` (tras consolidar `entregables/Fase1/analisis_necesidad_UGV.md`), el modelo SysML v2 de `Modelos/` carece aún de un paquete formal del **Dominio del Problema (Fases 1 y 2)**. Sin un archivo `Modelos/00_problema.sysml` que defina `package Problema` con las necesidades de los *stakeholders* (`SN_*`), las medidas de efectividad (`MOE_*`), el contexto caja negra, los casos de uso/funciones y los subsistemas conceptuales, los responsables de subsistema no podrán declarar en la Fase 3 las relaciones `dependency` exigidas (`derivado de`, `refina`, `procede de`) sin provocar errores de símbolo no resuelto en Spec42.

## What Changes

1. **Crear `Modelos/00_problema.sysml` (`package Problema`)** con diseño **ligero, conciso y fiel al pliego oficial** (sin inflar ni inventar requisitos adicionales, importando solo `ScalarValues::*` y `TiposBase::*` para evitar dependencias circulares):
   - **Estructura de Contexto (Fase 1):** bloque caja negra `SistemaUGV_Problema` (representando el SoI completo del Lote 1, `Anexo I` §1.3), actores humanos y sistemas externos (`OperadorPMP`, `OperadorCPT`, `MantenedorLogistica`, `UnidadesSuperiores`, `OtrosUxVExternos`, `VehiculosTripuladosYTropas`, `InfraestructuraComunicacionesYGNSS`, `MediosTransporteEstrategico`, `EntornoTerrenoYObstaculos`) y composición `ContextoSistemaUGV` con interfaces externas de alto nivel.
   - **Necesidades de los *Stakeholders* (Fase 1):** 11 `requirement def` (`SN_OPS_01`, `SN_MOD_01`, `SN_MOV_01`, `SN_ENE_01`, `SN_AUT_01`, `SN_NAV_01`, `SN_COM_01`, `SN_CON_01`, `SN_UXV_01`, `SN_LOG_01`, `SN_PRO_01`) en correspondencia 1:1 con `entregables/Fase1/analisis_necesidad_UGV.md`.
   - **Comportamiento del Problema (Fases 1–2):** 8 `use case def` (las 7 familias de misiones del Lote 1 en `Anexo I` §6 + `UC_CicloMision` según `ROPE-07`) y las funciones conceptuales principales (`action def Func_*`) para trazabilidad de Fase 3.
   - **Subsistemas Conceptuales (Fase 2):** 10 `part def` conceptuales de alto nivel (`SubsistemaEstructuralConceptual`, `SubsistemaMovilidadConceptual`, `SubsistemaEnergiaPropulsionConceptual`, `SubsistemaControlAutonomiaConceptual`, `SubsistemaPercepcionNavConceptual`, `SubsistemaIluminacionConceptual`, `SubsistemaComunicacionesConceptual`, `SubsistemaMandoRemotoConceptual`, `SubsistemaApoyoAereoConceptual`, `SubsistemaCargasMisionConceptual`) agrupados en `ArquitecturaConceptualUGV`.
   - **Parámetros / MoEs globales (Fases 1–2):** 18 `attribute def` (`MOE_01` a `MOE_18`) auditados contra el pliego (`Contrato` §1 y `Anexo I` §3 y §6), vinculados como atributos en `SistemaUGV_Problema`.
2. **Añadir dos vistas de lectura en `Modelos/11_vistas.sysml`** usando nombres cualificados en `expose` (sin modificar la cabecera de `import` ni las vistas existentes):
   - `vistaContextoProblema` (`InterconnectionView` exponiendo `Problema::ContextoSistemaUGV`).
   - `vistaArquitecturaConceptual` (`GeneralView` exponiendo `Problema::ArquitecturaConceptualUGV`).
3. **Registrar `Modelos/00_problema.sysml` como archivo compartido del equipo** (sin coordinador de referencia individual) en `AGENTS.md`, `README.md`, `docs/README.md`, `app.js`, `docs/app.js` y `openspec/specs/coordinacion-entre-responsables/spec.md` (actualizando el inventario de 14 a 15 archivos `.sysml`).
4. **Actualizar el estado en `docs/plan_cierre_fases_1_2.md`** y en `entregables/Fase1/analisis_necesidad_UGV.md` (§7) reflejando la existencia de `Modelos/00_problema.sysml`.

## Capabilities

### New Capabilities
- `dominio-del-problema`: paquete SysML v2 `Problema` (`Modelos/00_problema.sysml`) y sus vistas asociadas en `Modelos/11_vistas.sysml`, formalizando de forma ligera y fiel al pliego las 11 necesidades `SN_*`, 18 `MOE_*`, contexto caja negra, 8 casos de uso, funciones principales y 10 subsistemas conceptuales como base de trazabilidad para Fase 3.

### Modified Capabilities
- `coordinacion-entre-responsables`: se actualizan `Archivos compartidos` y `Tabla oficial de responsables de Modelos/*.sysml` únicamente para incorporar el nuevo archivo `00_problema.sysml` como **Compartido (equipo)** sin coordinador de referencia (pasando de 14 a 15 archivos `.sysml`), sin alterar ninguna regla ni responsable existente.

## Auditoría contra el pliego y protección de requisitos

- **Fuentes primarias auditadas (`2026-11-30`)**: `docs/ROBOT_TERRESTRE_Contrato.pdf` (§1) y `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (§1.1–1.5, §3.1 `RGEN-01..29`, §3.2 `RLT1-01..14`, §3.4–§3.9 `ROPE-01..10`, `RPdO-01..08`, `RNAV-01`, `RCOM-01..05`, `RSW-01..08`, y §6). Todas las cifras de `MOE_01`..`MOE_18` reproducen literalmente los umbrales y objetivos auditados en `entregables/Fase1/analisis_necesidad_UGV.md` sin inventar valores.
- **Requisitos existentes en `Modelos/*.sysml`**: no se modifica, elimina ni relaja ningún requisito ni bloque de los archivos `00_tipos_base.sysml` ni `01`–`10`. Además, `Problema::SN_*` no se expone en `vistaRequisitos` ni añade cláusulas `satisfy` (preservando la regla de satisfacción única de `AGENTS.md`).
- **Requisitos existentes en OpenSpec (`coordinacion-entre-responsables`)**:
  - *Requisitos afectados*: `Archivos compartidos` y `Tabla oficial de responsables de Modelos/*.sysml` en `openspec/specs/coordinacion-entre-responsables/spec.md`.
  - *Cambio solicitado*: añadir `00_problema.sysml` al listado de archivos compartidos del equipo (sin coordinador de referencia) y actualizar el conteo de 14 a 15 archivos `.sysml`.
  - *Justificación y autorización*: consecuencia directa de crear `Modelos/00_problema.sysml` como activo compartido solicitado por `@juanuniovi` (`2026-12-01`, Issue `#23`). Queda pendiente de confirmación explícita al revisar esta propuesta antes de aplicar el cambio.

## Fuera de alcance

- El saneamiento de los archivos compartidos existentes (`00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`) se tratará en un bloque independiente del Issue `#23` para aislar la modificación de requisitos vigentes (`RGEN-14`, `RGEN-15`, `ModoSigiloso`).
- No se editan archivos de subsistemas individuales (`01` a `08`) ni se añaden todavía relaciones `dependency` de Fase 3 en ellos.

## Impact

- `Modelos/00_problema.sysml` (nuevo archivo compartido).
- `Modelos/11_vistas.sysml` (2 vistas nuevas al final, usando nombres cualificados en `expose`, sin tocar la cabecera).
- `AGENTS.md`, `README.md`, `docs/README.md`, `app.js`, `docs/app.js` (registro de `00_problema.sysml` como compartido).
- `docs/plan_cierre_fases_1_2.md` y `entregables/Fase1/analisis_necesidad_UGV.md` (actualización de estado/enlace).
- `openspec/specs/dominio-del-problema/spec.md` (nueva) y `openspec/specs/coordinacion-entre-responsables/spec.md` (actualizada al archivar).
- Validación requerida en Spec42: `spec42 check Modelos` (0 errores, 0 avisos) y renderizado de todas las vistas declaradas en `Modelos/11_vistas.sysml` (si Spec42 no es accesible en el entorno de ejecución, se documentará la validación pendiente para ejecución local del autor antes de integrar en `main`).
