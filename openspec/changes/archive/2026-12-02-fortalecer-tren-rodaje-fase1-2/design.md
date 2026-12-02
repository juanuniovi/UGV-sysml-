# Design

## Context

`Modelos/02_tren_rodaje.sysml` define `RuedaTraccionIndependiente`, `SuspensionNeumaticaRegulable`, `ServodireccionMultieje`, `SistemaFrenadoServicio` y el bloque principal `TrenRodajeRuedas`, conectado en `09_sistema_ugv.sysml` mediante `chassisMount`, `powerInput` y `controlBus`. Sin embargo, las subpiezas no tienen puertos ni conexiones internas, `ReqTraccionRuedas` (`RLT1-01`) y `ReqPrestacionesMovilidad` (`RLT1-03`) usan `require constraint { true }`, faltan MoEs tipados con `TiposBase`, falta el flujo funcional de Fase 2 y no existen vistas propias en `11_vistas.sysml`.

## Goals / Non-Goals

**Goals:**
- Sustituir los 2 `require constraint { true }` por restricciones verificables trazadas al pliego (`RLT1-01` y `RLT1-03.a..e`).
- Incorporar MoEs de movilidad y presupuestos de masa tipados con `TiposBase`.
- Conectar internamente los 4 subcomponentes (`suspensionNeumatica`, `ruedas`, `servodireccion`, `sistemaFrenadoServicio`) en las redes mecánica, eléctrica y *drive-by-wire*, manteniendo compatibilidad total con `09_sistema_ugv.sysml`.
- Añadir el flujo funcional `DesplazarseTodoterreno` (`action def` + `perform action`) alineado con `Problema::Func_DesplazarseTodoterreno`.
- Añadir 3 vistas limpias en `11_vistas.sysml` (`vistaEstructuraTrenRodaje`, `vistaConexionesTrenRodaje`, `vistaConexionesBarcazaRodaje`) y validar con Spec42 (0 errores, 0 avisos, 100 % de vistas renderizadas).

**Non-Goals:**
- Editar archivos ajenos o compartidos (`00_tipos_base.sysml`, `03_planta_motriz.sysml`, `04_1_control.sysml`, `09_sistema_ugv.sysml`).
- Introducir requisitos `SR-*` o dependencias `dependency` de Fase 3.

## Decisions

1. **Topología de conexiones internas de `TrenRodajeRuedas`:**
   - **Mecánica (`MechanicalMountPort`):** `chassisMount` → `suspensionNeumatica.anclajeChasis`; `suspensionNeumatica.soporteRueda` → `ruedas.anclajeSuspension`; `servodireccion.actuacionDireccion` → `ruedas.interfazDireccion`; `sistemaFrenadoServicio.actuacionFreno` → `ruedas.interfazFrenado`.
   - **Eléctrica (`ElectricalPowerPort`):** `powerInput` → `ruedas.powerInput`; `sistemaFrenadoServicio.enlaceRegenerativo` → `ruedas.potenciaRegenerativa`.
   - **Control *drive-by-wire* (`DataBusPort`):** `controlBus` → `ruedas.controlBus`, `servodireccion.controlBus`, `sistemaFrenadoServicio.controlBus` y `suspensionNeumatica.controlBus`.
   - **Motivo:** Modela fielmente las tres redes físicas y de control del tren de rodaje y genera un IBD interno claro donde las 4 piezas interactúan directamente con `ruedas` como nodo actuador principal.

2. **Exposición limpia de vistas IBD en `Modelos/11_vistas.sysml`:**
   - **Decisión:** En `vistaConexionesTrenRodaje`, exponer explícitamente las 4 subpartes (`suspensionNeumatica`, `ruedas`, `servodireccion`, `sistemaFrenadoServicio`) y sus 4 conexiones entre hermanos (`c_suspension_ruedas`, `c_direccion_ruedas`, `c_freno_ruedas`, `c_freno_regen_ruedas`), evitando el bug de duplicación de Spec42 0.60.2 al exponer un `part def` con cláusulas `satisfy`.
   - **Vista conjunta `vistaConexionesBarcazaRodaje`:** exponer desde `SistemaUGV::PlataformaUGV` las partes `barcaza`, `rodaje`, `plantaMotriz` y `control` junto a sus enlaces `c_barcaza_rodaje`, `c_barcaza_powertrain`, `c_barcaza_control`, `c_power_traction` y `c_drive_by_wire`, mostrando la cadena completa de soporte estructural y movilidad.

3. **Tipado con `TiposBase` y preservación de compatibilidad:**
   - Se tipan `alturaLibreSueloMm`, `alturaDespejeMinimaMm`, `alturaDespejeMaximaMm` y `obstaculoVerticalCm` con `Longitud`; `velocidadCarreteraKmh` y `velocidadCampoTravesKmh` con `Velocidad`; `pendienteFrontalPct` y `pendienteLateralPct` con `Porcentaje`; y `masaKg` / `masaTotalKg` con `Masa`.
   - Como `Longitud`, `Velocidad`, `Porcentaje` y `Masa` especializan `Real` (`:> Real`), todas las expresiones numéricas existentes siguen siendo válidas sin romper ningún archivo.

## Risks / Trade-offs

- **Multiplicidad `ruedas : RuedaTraccionIndependiente[4..8]` en conexiones IBD:** En SysML v2 y Spec42, conectar una parte singular (`suspensionNeumatica`, `servodireccion`, `sistemaFrenadoServicio`) a una parte con multiplicidad `[4..8]` (`ruedas`) es sintácticamente válido, pero debe comprobarse en `spec42 check Modelos` y en el renderizado de `vistaConexionesTrenRodaje` que no genere avisos ni anomalías visuales.
