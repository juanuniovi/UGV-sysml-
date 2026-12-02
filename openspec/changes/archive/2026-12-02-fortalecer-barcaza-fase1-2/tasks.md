# Tasks

## 1. Atributos físicos, MoEs y requisitos verificables en `Modelos/01_barcaza.sysml`

- [x] 1.1 Añadir atributos físicos y MoEs tipados con `TiposBase` (`Masa`, `Longitud`, `Fuerza`, `Potencia`) en `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion`, `GanchoRemolqueSTANAG` y `BarcazaEstructural`, verificando que no queda ninguna magnitud física relevante como `Real` sin tipar.
- [x] 1.2 Sustituir `require constraint { true }` en `ReqBarcazaComun` (`RGEN-03`, `RGEN-28`) y `ReqGanchoSTANAG4101` (`RGEN-10`, `RLT1-14`) por restricciones verificables, actualizar `ReqCabestranteAutoRecuperacion` (`incluyePuntosEslingas`) y rotular en los docstrings los umbrales derivados de diseño interno (`nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0`), verificando 0 ocurrencias de `require constraint { true }` en `Modelos/01_barcaza.sysml`.
- [x] 1.3 Comprobar la unicidad de las cláusulas `satisfy requirement` de `SubsistemaBarcaza` frente a `Modelos/09_sistema_ugv.sysml` (sin duplicidades de satisfacción).

## 2. Puertos internos, conexiones IBD y flujo funcional en `Modelos/01_barcaza.sysml`

- [x] 2.1 Añadir los puertos internos y de contorno en `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion` (incluyendo `powerInput : ElectricalPowerPort`) y `GanchoRemolqueSTANAG`, y exponer `powerInputCabestrante : ElectricalPowerPort` en `BarcazaEstructural` manteniendo intactos los 6 puertos mecánicos usados por `09_sistema_ugv.sysml`.
- [x] 2.2 Declarar las conexiones internas (`connection c_chasis_cabestrante`, `connection c_chasis_gancho`) y los enlaces de contorno (`binding`) en `BarcazaEstructural`, verificando que todos los subcomponentes quedan conectados y sin puertos internos huérfanos.
- [x] 2.3 Añadir el flujo funcional `action def SoportarYProtegerEstructura` y su asignación `perform action soportarYProteger` en `BarcazaEstructural` (alineado con `Problema::Func_SoportarYProteger`).

## 3. Vistas propias en `Modelos/11_vistas.sysml` y validación con Spec42

- [x] 3.1 Añadir al final de `Modelos/11_vistas.sysml` (sin modificar la cabecera compartida) las vistas `vistaEstructuraBarcaza : GeneralView` y `vistaConexionesBarcaza : InterconnectionView` usando nombres cualificados en `expose`.
- [x] 3.2 Ejecutar `spec42 check Modelos` y verificar **0 errores y 0 avisos** en todo el modelo.
- [x] 3.3 Ejecutar `spec42 diagram Modelos` y `spec42 diagram Modelos --view <vista>` para todas las vistas declaradas (incluidas `vistaEstructuraBarcaza`, `vistaConexionesBarcaza` y `vistaConexionesPlataforma`), verificando el renderizado completo del 100 % de las vistas.
- [x] 3.4 Preparar (sin publicar hasta confirmación del usuario) el borrador del issue dirigido a `@cesarbobes` solicitando la alimentación eléctrica auxiliar para `BarcazaEstructural::powerInputCabestrante` y la futura conexión en `09_sistema_ugv.sysml`.

## Workflow follow-up

- Revisar el resultado de `01_barcaza.sysml` y sus vistas con el usuario antes de archivar (`opsx-archive`) y continuar con el Punto 2 (`02_tren_rodaje.sysml`).
