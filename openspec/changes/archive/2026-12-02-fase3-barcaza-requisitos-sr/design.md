# Design

## Context

`Modelos/01_barcaza.sysml` tiene cerradas las Fases 1 y 2 (`Req*`, MoEs tipados con `TiposBase`, conexiones IBD internas y flujo funcional `SoportarYProtegerEstructura`). Este Bloque 3A añade la capa de requisitos de solución (`SR-EST-01..05`) y trazabilidad `dependency` hacia `Modelos/00_problema.sysml` conforme a `robotica26.dieecs.com/fase-3`.

## Goals / Non-Goals

**Goals:**
- Importar `Problema::*` en `SubsistemaBarcaza` y definir `SysReq` localmente (sin editar `00_tipos_base.sysml`).
- Añadir `SR-EST-01..05` con texto `shall`, `pliego`, `prioridad`, `verificacion` y `require constraint` verificable.
- Conectar cada `SR-EST-*` mediante `dependency` a 1 necesidad `Problema::SN_*` (*derivado de*) y a ≥ 1 `Problema::MOE_*` o `Func_*` (*refina*).
- Conectar `BarcazaEstructural` mediante `dependency` a `Problema::SubsistemaEstructuralConceptual` (*procede de*).
- Satisfacer de forma única los 5 `SR-EST-*` cubriendo `BarcazaEstructural`, `chasisProtegidoEnV`, `cabestranteAutoRecuperacion` y `ganchoRemolqueSTANAG4101`.
- Mantener 0 errores, 0 avisos y 100 % de vistas renderizadas en Spec42.

**Non-Goals:**
- Refactorizar los puertos internos a `item def` + `out item` / `~Puerto` (corresponde al Bloque 3B).
- Modificar `Modelos/02_tren_rodaje.sysml` o archivos compartidos.

## Decisions

1. **Definición local de `SysReq` y preservación de `Req*`:**
   - **Decisión:** Definir `requirement def SysReq` localmente dentro de `SubsistemaBarcaza` y mantener intactos los 5 `requirement def Req*` existentes junto a sus `satisfy`, exactamente como ya valida Spec42 en `04_2_navegacion.sysml` y `04_3_iluminacion.sysml`.
   - **Motivo:** Evita tocar archivos compartidos (`00_tipos_base.sysml`) y preserva todos los requisitos ya consolidados sin rupturas.

2. **Sintaxis de `satisfy` para usos de requisitos `SR-EST-*`:**
   - En SysML v2 / Spec42, al ser `SR_EST_01..05` usos de requisito (`requirement <'SR-EST-01'> SR_EST_01 : SysReq { ... }`), la satisfacción dentro de `BarcazaEstructural` se declara como `satisfy SR_EST_01;` (o `satisfy SR_EST_03 by chasisProtegidoEnV;`).
   - Se verificará con `spec42 check Modelos` y `spec42 diagram Modelos --view VistasUGV::vistaRequisitos` que todos los `SR-EST-*` aparezcan correctamente sin errores ni avisos.

3. **Distribución de métodos de verificación:**
   - `SR-EST-01` (tara): `"ensayo"`
   - `SR-EST-02` (barcaza común modular): `"inspección"`
   - `SR-EST-03` (casco en V STANAG ≥ 1): `"análisis o simulación"`
   - `SR-EST-04` (cabestrante ≥ 50 kN + eslingas): `"ensayo"`
   - `SR-EST-05` (gancho STANAG 4101 ≥ 3000 kg): `"ensayo"`

## Risks / Trade-offs

- **Sintaxis de `satisfy` con usos de requisito en Spec42 0.60.2:** Comprobar durante `opsx-apply` que `satisfy SR_EST_01;` y `satisfy SR_EST_03 by chasisProtegidoEnV;` compilan con 0 avisos y que `vistaRequisitos` y `vistaConexionesBarcaza` siguen renderizando limpiamente.
