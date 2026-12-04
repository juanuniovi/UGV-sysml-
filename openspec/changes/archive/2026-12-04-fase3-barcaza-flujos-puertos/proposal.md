# Proposal

## Why

Completado el Bloque 3A (`SR-EST-01..05` y retirada de umbrales estimados en `Modelos/01_barcaza.sysml`), el **Bloque 3B de la Fase 3 (`robotica26.dieecs.com/fase-3`, Estructura b)** requiere especificar los flujos que circulan por los puertos internos de `SubsistemaBarcaza` con tipo, unidad y dirección (`item def`, `out item` y puerto conjugado `~`), así como dejar preparado el puerto de control lógico del cabestrante motorizado (`controlCabestrante : DataBusPort`) para su coordinación con `04_1_control.sysml` (`@EloySuarezCostales`).

## What Changes

- **Definición de ítems y puertos internos con dirección en `Modelos/01_barcaza.sysml`:**
  - `item def EsfuerzoTiroCabestrante` (`attribute fuerzaTiroKN : Fuerza;`) + `port def PuertoTiroCabestrante` (`out item esfuerzoTiro : EsfuerzoTiroCabestrante;`).
  - `item def EsfuerzoArrastreRemolque` (`attribute cargaArrastreKg : Masa;`) + `port def PuertoArrastreRemolque` (`out item esfuerzoArrastre : EsfuerzoArrastreRemolque;`).
  - Sustituir los puertos internos genéricos de anclaje entre subcomponentes (`anclajeCabestrante`/`anclajeGanchoRemolque` y `anclajeChasis`) por puertos tipados con dirección y conjugados (`PuertoTiroCabestrante` / `~PuertoTiroCabestrante` y `PuertoArrastreRemolque` / `~PuertoArrastreRemolque`), actualizando `c_chasis_cabestrante` y `c_chasis_gancho` en `BarcazaEstructural`.
- **Puerto de control lógico del cabestrante motorizado (`DataBusPort`):**
  - Añadir `port controlInput : DataBusPort;` en `CabestranteAutoRecuperacion`.
  - Exponer `port controlCabestrante : DataBusPort;` en `BarcazaEstructural` y conectarlo internamente con `connection c_barcaza_ctrl_cabestrante`.
- **Compatibilidad externa intacta:**
  - Los 6 puertos mecánicos de contorno (`rodajeMount`, `powertrainMount`, `avionicaMount`, `interfazFrontalCarga`, `interfazSuperiorCarga`, `interfazTraseraCarga`) y `powerInputCabestrante` conservan exactamente su nombre y tipo (`TiposBase`) para mantener 100 % de compatibilidad con `Modelos/09_sistema_ugv.sysml`.

### Fuera de alcance
- No se editan archivos ajenos ni compartidos (`00_tipos_base.sysml`, `04_1_control.sysml`, `09_sistema_ugv.sysml`).
- No se modifica `Modelos/02_tren_rodaje.sysml` (Bloques 3C y 3D).

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva independiente; pertenece a barcaza-chasis. -->

### Modified Capabilities
- `barcaza-chasis`: incorporar flujos mecánicos internos tipados con dirección (`item def`, `out item`, `~Puerto`) entre `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion` y `GanchoRemolqueSTANAG`, y añadir el puerto de control lógico `controlCabestrante : DataBusPort`.

## Impact

- **Archivo propio a modificar (en `opsx-apply`):** `Modelos/01_barcaza.sysml` (responsable: `@josescobedov`).
- **Requisitos contractuales relacionados:** `RGEN-10`, `RLT1-14`, `RGEN-23`, `RGEN-26`, `RGEN-01`/`RGEN-04` (operación no tripulada que motiva el mando remoto del cabestrante). **Sin conflictos ni modificaciones a requisitos existentes.**
- **Dependencias externas a gestionar mediante issues (previa confirmación del usuario):**
  1. Issue a `@EloySuarezCostales` (`04_1_control.sysml`): confirmar/habilitar órdenes de gobierno del cabestrante (recoger, soltar, parada) hacia `BarcazaEstructural::controlCabestrante`.
  2. Issue al equipo (`09_sistema_ugv.sysml`, archivo compartido): acordar la incorporación de `connection c_power_cabestrante connect plantaMotriz.powerOutputAuxiliar to barcaza.powerInputCabestrante;` tras el cierre del issue `#31` por `@cesarbobes`.
