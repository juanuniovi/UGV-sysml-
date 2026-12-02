# Tasks

## 1. Refactorización concisa de `Modelos/07_uav_cenital.sysml`

- [x] 1.1 Definir las partes internas de `DronAereoExploracion` (`SistemaRotoresUAV`, `BateriaEmbarcadaUAV`, `ControladorVueloUAV`) y `DronAereoExploracion` con sus conexiones internas.
- [x] 1.2 Mantener `EstacionRecargaTechoUGV`, `CamaraGiroestabilizadaOptica` y `TranspondedorReleRadio` en formato conciso y añadir `CableUmbilicalUAV` (potencia + datos, desacoplable para preservar `ROPE-04`).
- [x] 1.3 Ensamblar `UAVApoyoCenital` preservando `landingMount`, `rechargePower` y `rfPortRelay`, conectando el cable umbilical entre la estación y el dron y enlazando cámara y antena/relé.
- [x] 1.4 Definir y satisfacer de forma única los 4 requisitos verificables (`ReqModosApoyoUAV`, `ReqVideoAereoSTANAG4609`, `ReqCableYReleAereoUAV`, `ReqPresupuestoDisenoUAV`) con MoEs tipados en `TiposBase` y 0 `{ true }`.

## 2. Vistas en `Modelos/11_vistas.sysml` y validación Spec42

- [x] 2.1 Actualizar `vistaEstructuraUAVCenital` y `vistaConexionesUAVCenital` en `Modelos/11_vistas.sysml` para mostrar estación, cable umbilical, partes internas del dron, cámara y antena/relé.
- [x] 2.2 Ejecutar `spec42.exe check Modelos` (0 errores y 0 avisos) y renderizar todas las vistas con `spec42.exe diagram Modelos --view <vista>` comprobando las proyecciones del UAV y del dron.
