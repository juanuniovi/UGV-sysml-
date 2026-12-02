# Proposal

## Why

Tras completar y archivar el Punto 1 del issue `#24` (`01_barcaza.sysml`), queda pendiente el **Punto 2 del issue `#24`** (`docs/plan_cierre_fases_1_2.md`): fortalecer `Modelos/02_tren_rodaje.sysml` y sus vistas propias en `Modelos/11_vistas.sysml`. Actualmente `02_tren_rodaje.sysml` mantiene dos requisitos con `require constraint { true }` (`ReqTraccionRuedas` `RLT1-01` y `ReqPrestacionesMovilidad` `RLT1-03`), sus cuatro subcomponentes (`RuedaTraccionIndependiente`, `SuspensionNeumaticaRegulable`, `ServodireccionMultieje` y `SistemaFrenadoServicio`) no tienen puertos ni conexiones internas para el IBD, varias magnitudes físicas usan `Real` sin tipar con `TiposBase`, falta el flujo funcional de Fase 2 y no existen vistas propias de Tren de Rodaje ni de acoplamiento Barcaza ↔ Rodaje en `Modelos/11_vistas.sysml`.

## What Changes

- **Atributos físicos y MoEs de subsistema en `Modelos/02_tren_rodaje.sysml`:**
  - Tipar las magnitudes físicas con `TiposBase` (`Longitud`, `Velocidad`, `Porcentaje`, `Masa`, `Potencia`) en `TrenRodajeRuedas` y sus 4 subcomponentes.
  - Añadir presupuestos de masa por subcomponente (`masaKg : Masa`) y los MoEs de movilidad trazables al pliego (`velocidadCarreteraKmh : Velocidad`, `velocidadCampoTravesKmh : Velocidad`, `pendienteFrontalPct : Porcentaje`, `pendienteLateralPct : Porcentaje`, `obstaculoVerticalCm : Longitud`, `esTraccionRuedas : Boolean`).
- **Sustitución de los 2 `require constraint { true }` por restricciones verificables:**
  - `ReqTraccionRuedas` (`RLT1-01`): `rodaje.esTraccionRuedas and rodaje.numeroRuedas >= 4`.
  - `ReqPrestacionesMovilidad` (`RLT1-03.a..e`, `Problema::MOE_05..08`): `rodaje.velocidadCarreteraKmh >= 75.0 and rodaje.velocidadCampoTravesKmh >= 50.0 and rodaje.pendienteFrontalPct >= 60.0 and rodaje.pendienteLateralPct >= 30.0 and rodaje.obstaculoVerticalCm >= 30.0`.
- **Puertos internos y conexiones IBD en `Modelos/02_tren_rodaje.sysml`:**
  - Definir puertos mecánicos (`MechanicalMountPort`), eléctricos (`ElectricalPowerPort`) y de control (`DataBusPort`) en `RuedaTraccionIndependiente`, `SuspensionNeumaticaRegulable`, `ServodireccionMultieje` y `SistemaFrenadoServicio`.
  - Conectar internamente los 4 subcomponentes (`suspensionNeumatica` ↔ `ruedas`, `servodireccion` ↔ `ruedas`, `sistemaFrenadoServicio` ↔ `ruedas` tanto mecánicamente como en regeneración eléctrica) y enlazarlos hacia los 3 puertos externos existentes (`chassisMount`, `powerInput`, `controlBus`) sin alterar su nombre ni romper `Modelos/09_sistema_ugv.sysml`.
- **Flujo funcional de Fase 2 en `Modelos/02_tren_rodaje.sysml`:**
  - Añadir `action def DesplazarseTodoterreno` y `perform action desplazarse` en `TrenRodajeRuedas` (alineado con `Problema::Func_DesplazarseTodoterreno`).
- **Vistas propias limpias en `Modelos/11_vistas.sysml`:**
  - Añadir `vistaEstructuraTrenRodaje` (`GeneralView` / BDD), `vistaConexionesTrenRodaje` (`InterconnectionView` / IBD interno limpio exponiendo directamente las 4 subpartes y sus conexiones internas para evitar duplicados en Spec42) y `vistaConexionesBarcazaRodaje` (`InterconnectionView` / IBD conjunto mostrando `barcaza` ↔ `rodaje` junto a `plantaMotriz` y `control`), sin modificar la cabecera compartida de `11_vistas.sysml`.

### Fuera de alcance
- No se editan archivos ajenos ni compartidos (`00_tipos_base.sysml`, `03_planta_motriz.sysml`, `04_1_control.sysml`, `09_sistema_ugv.sysml`).
- No se introducen aún requisitos `SR-*` ni enlaces `dependency` de Fase 3.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva independiente; todo pertenece al subsistema existente tren-rodaje. -->

### Modified Capabilities
- `tren-rodaje`: añadir restricciones verificables sin `{ true }` para `RLT1-01` y `RLT1-03`, MoEs y atributos tipados con `TiposBase`, arquitectura interna IBD entre suspensión, ruedas, servodirección y frenado, flujo funcional de movilidad y vistas propias BDD/IBD en `11_vistas.sysml`.

## Impact

- **Archivos propios a modificar (en fase `opsx-apply`):**
  - `Modelos/02_tren_rodaje.sysml` (responsable: `@josescobedov`).
  - `Modelos/11_vistas.sysml` (solo adición de vistas propias al final del paquete, sin tocar la cabecera compartida).
- **Requisitos contractuales relacionados (auditados frente a `entregables/Fase1/analisis_necesidad_UGV.md` y pliego CDTI Anexo I §3.2.1):**
  - `RLT1-01`: tracción basada en ruedas.
  - `RLT1-02`: configuración multirrueda 4x4, 6x6 u 8x8 (`numeroRuedas >= 4 and numeroRuedas <= 8`, sin cambios).
  - `RLT1-03.a..e`: carretera `>= 75 km/h`, campo a través `>= 50 km/h`, pendiente frontal `>= 60 %`, lateral `>= 30 %`, obstáculo vertical `>= 30 cm` (objetivo deseable `40 cm`).
  - `RLT1-04`: tracción directa e independiente en cada rueda (`parNominalNm > 0.0`, sin cambios).
  - `RLT1-05`: suspensión neumática independiente retráctil y regulable con despeje `>= 350 mm` (sin cambios).
  - **Sin conflictos con requisitos existentes:** ningún requisito vigente se relaja, elimina ni sustituye.
- **Dependencias externas:** los 3 puertos externos de `TrenRodajeRuedas` (`chassisMount`, `powerInput`, `controlBus`) ya están conectados en `09_sistema_ugv.sysml` con `barcaza`, `plantaMotriz` y `control`; no se requiere modificar archivos ajenos en esta fase.
