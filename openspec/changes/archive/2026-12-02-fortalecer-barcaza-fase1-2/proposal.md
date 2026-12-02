# Proposal

## Why

El subsistema de barcaza estructural (`Modelos/01_barcaza.sysml`) tiene pendiente el cierre de Fases 1 y 2 recogido en el issue `#24` (`docs/plan_cierre_fases_1_2.md`, Bloque 1 — Barcaza): dos requisitos contractuales (`ReqBarcazaComun` `RGEN-03` y `ReqGanchoSTANAG4101` `RGEN-10`) siguen con `require constraint { true }`, sus subcomponentes internos carecen de puertos y conexiones para el Diagrama Interno de Bloques (IBD), faltan los MoEs y atributos físicos tipados con `TiposBase`, no cuenta con flujo funcional de soporte estructural y no dispone de vistas propias en `Modelos/11_vistas.sysml`.

Este cambio aborda únicamente el **Punto 1 del issue `#24` (`01_barcaza.sysml` y sus vistas propias)** para validar de forma incremental y comprensible la barcaza antes de pasar al Punto 2 (`02_tren_rodaje.sysml`).

## What Changes

- **Atributos físicos y MoEs de subsistema en `Modelos/01_barcaza.sysml`:**
  - Añadir dimensiones envolventes (`longitudTotalMm`, `anchuraTotalMm`, `alturaTotalMm` con `TiposBase::Longitud`), presupuestos de masa por subcomponente (`masaKg : TiposBase::Masa`) y tipar las magnitudes físicas existentes con `TiposBase` (`Fuerza`, `Masa`, `Potencia`, `Longitud`).
  - Añadir atributos verificables en `BarcazaEstructural` y `GanchoRemolqueSTANAG` (`esBarcazaComunModular`, `numInterfacesCarga`, `compatibleSTANAG4101`, `capacidadArrastreKg`, `esEscamoteable`).
- **Sustitución de los 2 `require constraint { true }` por restricciones verificables:**
  - `ReqBarcazaComun` (`RGEN-03`): condición verificable sobre arquitectura común modular y disponibilidad de interfaces normalizadas (`barcaza.esBarcazaComunModular and barcaza.numInterfacesCarga >= 3`).
  - `ReqGanchoSTANAG4101` (`RGEN-10`, `RLT1-14`): condición verificable sobre compatibilidad STANAG 4101 y capacidad de arrastre (`gancho.compatibleSTANAG4101 and gancho.capacidadArrastreKg >= 3000.0`).
  - Documentar explícitamente los requisitos existentes `ReqProteccionCascoEnV` (`nivelProteccionSTANAG >= 1`) y `ReqCabestranteAutoRecuperacion` (`capacidadTiroKN >= 50.0`) distinguiendo la trazabilidad contractual (`RGEN-03`, `RGEN-23`, `RGEN-26`) de los umbrales numéricos derivados de diseño interno.
- **Puertos internos, conexiones (`connection`) y enlaces de contorno (`binding`) para IBD:**
  - Añadir puertos en `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion` y `GanchoRemolqueSTANAG`, incluyendo `powerInput : ElectricalPowerPort` en el cabestrante motorizado (expuesto en `BarcazaEstructural` como `powerInputCabestrante : ElectricalPowerPort` para futura conexión con Planta Motriz).
  - Conectar internamente `chasisProtegidoEnV` con `cabestranteAutoRecuperacion` y `ganchoRemolqueSTANAG4101` mediante `connection`, y enlazar mediante `binding` los puertos mecánicos de contorno existentes (`rodajeMount`, `powertrainMount`, `avionicaMount`, `interfazFrontalCarga`, `interfazSuperiorCarga`, `interfazTraseraCarga`) sin alterar sus nombres ni romper `Modelos/09_sistema_ugv.sysml`.
- **Flujo funcional de Fase 2 en `Modelos/01_barcaza.sysml`:**
  - Añadir `action def SoportarYProtegerEstructura` y `perform action` en `BarcazaEstructural`, alineado con `Problema::Func_SoportarYProteger`.
- **Vistas propias de Barcaza en `Modelos/11_vistas.sysml`:**
  - Añadir `vistaEstructuraBarcaza` (`GeneralView` / BDD) y `vistaConexionesBarcaza` (`InterconnectionView` / IBD) usando nombres cualificados (`SubsistemaBarcaza::*` y `SubsistemaBarcaza::BarcazaEstructural`), sin modificar la cabecera compartida de `11_vistas.sysml`.

### Fuera de alcance
- No se edita `Modelos/02_tren_rodaje.sysml` (se abordará en el siguiente bloque incremental tras validar la barcaza).
- No se editan archivos compartidos ni ajenos (`00_tipos_base.sysml`, `03_planta_motriz.sysml`, `09_sistema_ugv.sysml`).
- No se abordan aún los requisitos `SR-*` ni las dependencias `dependency` de Fase 3 (quedan para el bloque de Fase 3).

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva independiente; todo pertenece al subsistema existente barcaza-chasis. -->

### Modified Capabilities
- `barcaza-chasis`: incorporar requisitos verificables sin `{ true }` para `RGEN-03` y `RGEN-10`, MoEs y atributos físicos tipados con `TiposBase`, arquitectura interna de puertos y conexiones IBD, flujo funcional de soporte estructural y vistas propias BDD/IBD.

## Impact

- **Archivos propios a modificar (en fase `opsx-apply`):**
  - `Modelos/01_barcaza.sysml` (responsable: `@josescobedov`).
  - `Modelos/11_vistas.sysml` (solo adición de vistas propias de Barcaza al final del paquete, sin tocar la cabecera compartida).
- **Requisitos contractuales relacionados (auditados frente a `entregables/Fase1/analisis_necesidad_UGV.md` y pliego CDTI Anexo I):**
  - `RGEN-03`: barcaza común modular.
  - `RGEN-10` / `RLT1-14`: gancho trasero STANAG 4101 para arrastre $\ge 3.000\text{ kg}$ (escamoteable deseable).
  - `RGEN-23` / `RGEN-26`: puntos de anclaje con eslingas y cabestrante de autorrecuperación (umbral `>= 50.0 kN` rotulado como derivado de diseño interno).
  - `RGEN-28`: puntos de interfaz normalizados para cargas de pago (`PI-1..PI-4`).
  - `RLT1-06`: tara de plataforma entre `3500.0` y `7000.0 kg` (sin cambios; ya auditado en Issue `#20`).
  - **Sin conflictos con requisitos existentes:** ningún requisito vigente se relaja, elimina ni contradice.
- **Dependencia externa identificada (a gestionar mediante issue con confirmación del usuario):**
  - Alimentación eléctrica del `CabestranteAutoRecuperacion` (`BarcazaEstructural::powerInputCabestrante`): requerirá coordinar con `@cesarbobes` (`03_planta_motriz.sysml`) una salida de potencia auxiliar o asignación en el bus de potencia, y posteriormente con el equipo la conexión correspondiente en `09_sistema_ugv.sysml`. Queda fuera de `tasks.md` cualquier edición sobre archivos ajenos o compartidos.
