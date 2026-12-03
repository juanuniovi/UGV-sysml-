# Design

## Context

Simplificación estructural de `Modelos/06_estaciones_control.sysml` y sus vistas en `Modelos/11_vistas.sysml` solicitada y autorizada por `@juanuniovi` (`2026-12-03`) para reducir la complejidad del subsistema al mínimo literal del `Anexo I §1.3`, en línea con la simplicidad aplicada en `Modelos/08_cargas_pago.sysml`.

## Goals / Non-Goals

**Goals:**
- Reducir `PuestoMandoPortable` a los **3 bloques literales de §1.3** (`PuestoOperacionPMP`, `EnlaceRadioBLOSPMP`, `AuxiliaresDesplieguePMP`) con **4 conexiones reales** (`c_pmp_datos`, `c_pmp_rf`, `c_pmp_pwr_puesto`, `c_pmp_pwr_radio`).
- Simplificar `ConsolaPortableCPT` a **caja negra** (0 subpartes internas, 0 conexiones internas), manteniendo `rfPortLOS`, sus MoEs y sus 2 requisitos verificables.
- Preservar al 100 % los 6 requisitos contractuales verificables, su `satisfy` único, todos los MoEs y la compatibilidad con `Modelos/09_sistema_ugv.sysml`.
- Dejar 2 vistas propias en `Modelos/11_vistas.sysml` (`vistaEstructuraEstacionesControl` y `vistaConexionesPMP`), retirando `vistaConexionesCPT`.
- Actualizar la presentación visual en `entregables/estaciones-control/` con los SVGs regenerados por `spec42 diagram`.

**Non-Goals:**
- No modificar ningún requisito contractual del pliego ni sus restricciones verificables.
- No editar archivos compartidos (`00`, `09`, `10`, cabecera de `11_vistas.sysml`) ni archivos de otros responsables.

## Decisions

### 1. Descomposición mínima literal del `Anexo I §1.3` en `Modelos/06_estaciones_control.sysml`
- **`PuestoOperacionPMP`**: integra estación de trabajo rugerizada, GUI C2 con 3 interfaces independientes (`RPdO-06`), monitores 360/UAV (`RPdO-07`) y conmutación `RGEN-09`. Puertos: `powerInput : ElectricalPowerPort`, `dataBus : DataBusPort`. MoEs: `masaKg`, `potenciaConsumoWatts`, `numInterfacesIndependientes = 3`.
- **`EnlaceRadioBLOSPMP`**: subsistema auxiliar de comunicaciones BLOS. Puertos: `powerInput : ElectricalPowerPort`, `dataBus : DataBusPort`, `rfPort : RFPort`. MoEs: `masaKg`, `potenciaConsumoWatts`, `alcanceEnlaceBLOSKm`, `latenciaTeleoperacionMs`.
- **`AuxiliaresDesplieguePMP`**: alimentación eléctrica autónoma, pérgola, mesas, sillas y baúles rugerizados (`Anexo I §1.3`, `RPdO-05`). Puerto: `powerOutput : ElectricalPowerPort`. MoEs: `masaKg`, `potenciaNominalWatts`, `autonomiaGeneradorHoras`, `tiempoDespliegueMin`.
- **`ConsolaPortableCPT`**: bloque caja negra sin subpartes internas (equivalente a los módulos de `08_cargas_pago.sysml`), con `port rfPortLOS : RFPort`, MoEs y 2 requisitos satisfechos.

### 2. Vistas en `Modelos/11_vistas.sysml` y presentación visual
- Se conservan `vistaEstructuraEstacionesControl` (ahora 5 bloques ultra-legibles) y `vistaConexionesPMP` (3 bloques, 4 conexiones); se retira `vistaConexionesCPT` (al no haber conexiones internas) y en la presentación se usa `vistaConexionesSoI` o la ficha visual de la CPT junto a `ref_cpt.jpg`.

## Risks / Trade-offs

- **[Cambios en `vistaConexionesSoI` y `vistaConexionesComunicaciones`]** → Mitigación: ambos exponen `puestoMando` y `consolaCPT` y conectan `rfPortBLOS` / `rfPortLOS` (intactos); se revalidará el 100 % de las vistas con `spec42 check Modelos` y `spec42 diagram Modelos --view <vista>`.
