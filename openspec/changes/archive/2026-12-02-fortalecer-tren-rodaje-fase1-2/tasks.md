# Tasks

## 1. Atributos físicos, MoEs y requisitos verificables en `Modelos/02_tren_rodaje.sysml`

- [x] 1.1 Tipar las magnitudes físicas y añadir MoEs de movilidad y presupuestos de masa (`Masa`, `Longitud`, `Velocidad`, `Porcentaje`, `Potencia`) en `RuedaTraccionIndependiente`, `SuspensionNeumaticaRegulable`, `ServodireccionMultieje`, `SistemaFrenadoServicio` y `TrenRodajeRuedas`.
- [x] 1.2 Sustituir `require constraint { true }` en `ReqTraccionRuedas` (`RLT1-01`) y `ReqPrestacionesMovilidad` (`RLT1-03.a..e`: `>= 75 km/h`, `>= 50 km/h`, `>= 60 %`, `>= 30 %`, `>= 30 cm`) por restricciones verificables, verificando 0 ocurrencias de `require constraint { true }` en `Modelos/02_tren_rodaje.sysml`.
- [x] 1.3 Comprobar la unicidad de las cláusulas `satisfy requirement` de `SubsistemaTrenRodaje` frente a `Modelos/09_sistema_ugv.sysml`.

## 2. Puertos internos, conexiones IBD y flujo funcional en `Modelos/02_tren_rodaje.sysml`

- [x] 2.1 Añadir los puertos mecánicos, eléctricos y de control (`MechanicalMountPort`, `ElectricalPowerPort`, `DataBusPort`) en las cuatro subpartes del tren de rodaje, preservando intactos los puertos de contorno (`chassisMount`, `powerInput`, `controlBus`) usados por `09_sistema_ugv.sysml`.
- [x] 2.2 Declarar las conexiones internas entre subpartes (`c_suspension_ruedas`, `c_direccion_ruedas`, `c_freno_ruedas`, `c_freno_regen_ruedas`) y hacia los puertos de contorno (`chassisMount`, `powerInput`, `controlBus`) en `TrenRodajeRuedas`.
- [x] 2.3 Añadir el flujo funcional `action def DesplazarseTodoterreno` y su asignación `perform action desplazarse` en `TrenRodajeRuedas` (alineado con `Problema::Func_DesplazarseTodoterreno`).

## 3. Vistas propias en `Modelos/11_vistas.sysml` y validación con Spec42

- [x] 3.1 Añadir al final de `Modelos/11_vistas.sysml` (sin tocar la cabecera compartida) las vistas limpias `vistaEstructuraTrenRodaje` (`GeneralView`), `vistaConexionesTrenRodaje` (`InterconnectionView`, exponiendo directamente las 4 subpartes y sus conexiones internas sin duplicados) y `vistaConexionesBarcazaRodaje` (`InterconnectionView`, exponiendo `barcaza`, `rodaje`, `plantaMotriz` y `control` con sus conexiones en `PlataformaUGV`).
- [x] 3.2 Ejecutar `spec42 check Modelos` y verificar **0 errores y 0 avisos** en todo el modelo.
- [x] 3.3 Ejecutar `spec42 diagram Modelos` y `spec42 diagram Modelos --view <vista>` sobre todas las vistas declaradas, verificando el renderizado completo del 100 % de las vistas y la ausencia de nodos duplicados en `vistaConexionesTrenRodaje`.

## Workflow follow-up

- Revisar el resultado de `02_tren_rodaje.sysml` y sus vistas con el usuario, archivar el cambio (`opsx-archive`) y, tras confirmación expresa del usuario, plantear el cierre del issue `#24` y la integración de la rama `feat/issue-24-barcaza-tren-rodaje` en `main`.
