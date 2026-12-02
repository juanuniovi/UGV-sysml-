# Design

## Context

Para mantener `Modelos/07_uav_cenital.sysml` conciso y legible (~120–145 líneas, acorde con `01_barcaza.sysml` y `02_tren_rodaje.sysml`), y reflejar fielmente la operación conectada por cable del dron hacia el UGV como antena/relé aéreo sin perder la compatibilidad con `ROPE-04`, se adopta una estructura compacta de bloques e interfaces preservando `landingMount`, `rechargePower` y `rfPortRelay` en `UAVApoyoCenital`.

## Goals / Non-Goals

**Goals:**
- Reducir la extensión del fichero a una definición clara y directa (~130 líneas) sin atributos ni máquinas de estados redundantes.
- Mantener los 4 bloques principales (`EstacionRecargaTechoUGV`, `DronAereoExploracion`, `CamaraGiroestabilizadaOptica`, `TranspondedorReleRadio`) e introducir `CableUmbilicalUAV` (desacoplable, potencia + datos) entre estación y dron.
- Mostrar explícitamente las partes internas de `DronAereoExploracion` (`rotores : SistemaRotoresUAV`, `bateria : BateriaEmbarcadaUAV`, `controladorVuelo : ControladorVueloUAV`) y sus conexiones internas.
- Mantener 4 `requirement def` verificables con `satisfy` único (0 `{ true }`) y validar con `spec42.exe` (0 errores, 0 avisos, 100 % vistas renderizadas).

**Non-Goals:**
- Modificar `05_comunicaciones.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` o la cabecera de `11_vistas.sysml`.

## Decisions

1. **Cable umbilical desacoplable (`CableUmbilicalUAV`):**
   - Conecta `estacionRecargaTechoUGV` con `dronAereoExploracion` llevando `ElectricalPowerPort` (`powerIn` → `powerOut`) y `DataBusPort` (`dataIn` ↔ `dataOut`), con `esDesacoplable : Boolean = true`.
   - De este modo el dron puede volar cautivo conectado compartiendo datos y alimentación continua con el UGV para actuar como antena/relé (`TranspondedorReleRadio`), y desacoplarse en vuelo libre `TELEOPERADO` conforme a `ROPE-04`.
2. **Descomposición interna de `DronAereoExploracion`:**
   - Subpartes: `rotores : SistemaRotoresUAV`, `bateria : BateriaEmbarcadaUAV` y `controladorVuelo : ControladorVueloUAV`.
   - Conexiones internas: entrada eléctrica `powerInput` → `bateria` → `rotores` y `controladorVuelo` + salidas `payloadPowerOut`/`radioPowerOut`; y buses de datos entre `dataBus` (cable umbilical), `controladorVuelo`, `rotores`, `videoInBus` (cámara) y `radioDataBus` (antena/relé).
3. **Vistas en `Modelos/11_vistas.sysml`:**
   - `vistaEstructuraUAVCenital` (`GeneralView`): expone `SubsistemaUAVCenital::*;` mostrando todos los bloques (incluidos `CableUmbilicalUAV` y las partes internas del dron) con sus puertos.
   - `vistaConexionesUAVCenital` (`InterconnectionView`): expone `SubsistemaUAVCenital::UAVApoyoCenital;` y `SubsistemaUAVCenital::UAVApoyoCenital::dronAereoExploracion;` (o vista específica verificada en Spec42) para que también se vean las conexiones internas del dron junto al cable umbilical y el resto del subsistema.

## Risks / Trade-offs

- **Proyección anidada en `InterconnectionView`:** en Spec42 hay que comprobar empíricamente si exponer `UAVApoyoCenital` junto con `UAVApoyoCenital::dronAereoExploracion` proyecta el interior del dron en un mismo IBD sin advertencias o errores; si Spec42 requiere una vista separada para el interior del dron o `--depth`, se ajustará en `11_vistas.sysml` durante la verificación.
