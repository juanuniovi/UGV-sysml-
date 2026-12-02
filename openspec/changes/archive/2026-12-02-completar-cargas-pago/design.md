# Design

## Context

Este diseño aborda el **[Issue #30](https://github.com/juanuniovi/UGV-sysml-/issues/30)** sobre `Modelos/08_cargas_pago.sysml` (`SubsistemaCargasPago`), su vista propia en `Modelos/11_vistas.sysml` y su presentación visual en `entregables/cargas-pago/`, aplicando la decisión de diseño de `@juanuniovi` de **máxima simplicidad y fidelidad estricta al pliego**: en Fases 1–2 no se introducen subcomponentes internos no exigidos por el Anexo I.

## Goals / Non-Goals

**Goals:**
- Añadir el `satisfy` faltante de `ReqMasaMaximaModulo` (`RLT1-07`) y 2 requisitos verificables nuevos (`RGEN-28`, `RLT1-13`) en `CargaPagoModular` sin `{ true }` y con satisfacción única.
- Eliminar las 7 subpartes sin tipar heredadas de la maqueta inicial que excedían lo exigido por el pliego (`RLT1-13`), dejando una jerarquía limpia de 4 bloques (`CargaPagoModular` + `Modulo_ISTAR`, `Modulo_Logistico`, `Modulo_MEDEVAC`) con MoEs tipados con `TiposBase`.
- Preservar el 100 % de compatibilidad con `Modelos/09_sistema_ugv.sysml` (`chassisMount`, `powerInput`, `dataBus`) y con `openspec/specs/cargas-pago-modulares/spec.md`.
- Añadir la vista `vistaEstructuraCargasPago` en `Modelos/11_vistas.sysml` y validar `spec42 check Modelos` (0 errores, 0 avisos) + 18/18 vistas renderizadas.
- Entregar una presentación visual sintética con SVGs reales de Spec42 y fotografías de referencia en `entregables/cargas-pago/`.

**Non-Goals:**
- No bajar al desglose interno de subcomponentes de cada carga de pago en Fases 1–2 (ni crear vistas IBD artificiales para bloques caja negra).
- No editar archivos compartidos (`00`, `09`, `10`, cabecera de `11_vistas.sysml`) ni archivos de otros responsables.
- No añadir cargas adicionales (`CP-04`, `CP-09`, `CP-10`, PI-1/PI-4) ni duplicar `ReqEstabilidadPuntosInterfaz` (`RGEN-29`).

## Decisions

### 1. Satisfacción única en `abstract part def CargaPagoModular`
- **Decisión**: declarar las 3 cláusulas `satisfy` (`ReqMasaMaximaModulo`, `ReqInterfazNormalizadaCargaPago`, `ReqCompatibilidadPuntoInterfazSuperior`) exclusivamente dentro de `CargaPagoModular`, con `require constraint` de 1 nivel (`modulo.<attr>`).
- **Justificación**: `SistemaUGVPesadoDual` (`09_sistema_ugv.sysml`) instancia `part cargaPagoMision : CargaPagoModular[0..1];` sin `satisfy ... by cargaPagoMision;`, evitando duplicados y manteniendo intacto `09_sistema_ugv.sysml`.

### 2. Arquitectura caja negra minimalista (4 bloques, 0 subpartes inventadas)
- **Decisión**: tras auditar `RLT1-13` (Anexo I §3.2.2) junto con `@juanuniovi`, se retiran las subpartes de maqueta (`cabinaAsistencialClimatizada`, `camillasAmortiguadas[2]`, `equipoMonitorizacionVital`, `plataformaPortaPalets`, `sistemaFijacionCarga`, `mastilTelescopico`, `cabezalOpticoTermicoGiroestabilizado`) y se modelan los 3 módulos como especializaciones limpias de `CargaPagoModular` con sus MoEs y redefiniciones `:>>`:
  - `Modulo_ISTAR` (`CP-05` `[OPCIONAL]`, `puntoInterfazAsignado = 2`): `alturaMastilMaxM : Longitud`, `alcanceReconocimientoKm : Longitud`.
  - `Modulo_Logistico` (`CP-07` `[OPCIONAL]`, `puntoInterfazAsignado = 3`, `potenciaNominalWatts = 0.0`): `capacidadCargaUtilLogisticaKg : Masa`, `volumenUtilM3 : Real`.
  - `Modulo_MEDEVAC` (`CP-08` `[OPCIONAL]`, `puntoInterfazAsignado = 3`): `capacidadBajas : Integer`, `climatizacionActiva : Boolean`.

### 3. Vista propia en `Modelos/11_vistas.sysml` y apoyo en `vistaConexionesSoI`
- **Decisión**: añadir únicamente `vistaEstructuraCargasPago` (`GeneralView`, `expose SubsistemaCargasPago::*;`), aprovechando `vistaConexionesSoI` para mostrar la integración externa de `cargaPagoMision` con `barcaza`, `plantaMotriz` y `control`.

### 4. Presentación visual en `entregables/cargas-pago/`
- **Decisión**: presentación HTML portable de 6 diapositivas con texto mínimo, 3 fotografías reales de Wikimedia Commons en local y los SVGs de Spec42 (`vistaEstructuraCargasPago`, `vistaConexionesSoI` y `vistaRequisitos`) con zoom/pan interactivo.

## Risks / Trade-offs

- **[Posible necesidad futura de descomposición interna en Fase 3]** → Mitigación: al estar la jerarquía, puertos, MoEs y requisitos ya cerrados y trazados, añadir subcomponentes en Fase 3 será puramente aditivo y guiado por necesidades de diseño real, sin arrastrar elementos de maqueta no justificados por el pliego.
