# Proposal

## Why

El paquete `SubsistemaUAVCenital` ([`Modelos/07_uav_cenital.sysml`](../../Modelos/07_uav_cenital.sysml)) necesita completarse de forma concisa y legible para cerrar la parte del UAV de Apoyo Cenital del *issue* `#27` (Fases 1 y 2 previo a la Fase 3), tipando sus componentes, mostrando las partes internas del dron y el cable umbilical desacoplable que lo une al UGV (potencia continua y compartición de datos para operar como antena/relé aéreo), incorporando requisitos verificables auditados frente a `docs/ROBOT_TERRESTRE_Anexo_I.pdf` y añadiendo sus vistas en [`Modelos/11_vistas.sysml`](../../Modelos/11_vistas.sysml).

## What Changes

- **Arquitectura concisa en `Modelos/07_uav_cenital.sysml`:**
  - Mantener los 4 bloques principales (`EstacionRecargaTechoUGV`, `DronAereoExploracion`, `CamaraGiroestabilizadaOptica` y `TranspondedorReleRadio`) e incorporar **`CableUmbilicalUAV`** (cable umbilical retráctil y desacoplable que transmite potencia y datos entre el UGV y el dron en vuelo cautivo conectado para operar como antena/relé, y puede desacoplarse en vuelo libre `TELEOPERADO` conforme a `ROPE-04`).
  - Descomponer **`DronAereoExploracion`** en sus partes internas visibles (`rotores : SistemaRotoresUAV`, `bateria : BateriaEmbarcadaUAV`, `controladorVuelo : ControladorVueloUAV`) con conexiones internas de potencia, mando y datos.
  - Preservar exactamente los puertos externos de `UAVApoyoCenital` (`landingMount`, `rechargePower`, `rfPortRelay`) conectados desde `Modelos/09_sistema_ugv.sysml`.
- **Requisitos verificables y MoEs con `satisfy` único:** cuatro requisitos concisos y verificables (sin `require constraint { true }`) trazables a `Anexo I §1.3`, `RGEN-05`, `RLT1-13 CP-09`, `ROPE-03`, `ROPE-04`, `RSW-07`, `§6` (*ISTAR* / *Sistema nodriza*) y apoyo a `RCOM-02`, más presupuesto numérico etiquetado como *requisito derivado de diseño interno*.
- **Vistas dedicadas en `Modelos/11_vistas.sysml`:** añadir `vistaEstructuraUAVCenital` (`GeneralView`) y `vistaConexionesUAVCenital` (`InterconnectionView`) exponiendo también el interior de `dronAereoExploracion` para que se vean sus partes internas y el cable umbilical, sin editar la cabecera compartida.

**Fuera de alcance en este cambio:**
- `Modelos/05_comunicaciones.sysml` y `#22` (`Modelos/definicion_protocolos_principales.md`).
- Archivos ajenos o compartidos (`00_problema.sysml`, `08_cargas_pago.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` y la cabecera de `11_vistas.sysml`).

## Capabilities

### New Capabilities
- `uav-cenital`: Tipado estructural conciso (incluyendo partes internas del dron y cable umbilical desacoplable), interconexión IBD, MoEs con `TiposBase`, requisitos contractuales verificables con `satisfy` único y vistas propias del subsistema `SubsistemaUAVCenital`.

### Modified Capabilities
<!-- Ninguna capacidad existente cambia a nivel de especificación -->

## Impact

- **Archivos modificados en implementación:** `Modelos/07_uav_cenital.sysml` y sección de vistas propias en `Modelos/11_vistas.sysml`.
- **Auditoría contractual (`docs/ROBOT_TERRESTRE_Anexo_I.pdf`) y protección de `ROPE-04`:**
  - `ROPE-04` (pág. 113) exige dos modos de apoyo: `TELEOPERADO` (independiente del UGV) y `CAUTIVO VIRTUAL` (seguimiento automático al UGV). Por confirmación del responsable (`@PelayoPacheRodriguez`), el cable umbilical se modela como **desacoplable**: habilita operación cautiva conectada por cable (potencia + datos compartidos + antena/relé aéreo) sin impedir el desacoplo para vuelo libre `TELEOPERADO`, preservando íntegramente `ROPE-04`.
  - Se auditan y preservan `§1.3`, `RGEN-05`, `RLT1-13 CP-09`, `ROPE-03`, `RSW-07` (`MPEG-TS`, `MPEG2/H264`, `KLV <= 2 s`, `STANAG 4609`), `§6` y apoyo a `RCOM-02` (sin duplicar `satisfy ReqEnlaceBLOS` de `05_comunicaciones.sysml`).
