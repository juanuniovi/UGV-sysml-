# Tasks

## 1. Simplificación de `Modelos/06_estaciones_control.sysml`

- [x] 1.1 Reemplazar los 9 bloques internos actuales por los 3 bloques literales del `Anexo I §1.3` para el PMP (`PuestoOperacionPMP`, `EnlaceRadioBLOSPMP`, `AuxiliaresDesplieguePMP`) con puertos reales (`dataBus`, `powerInput`, `powerOutput`, `rfPort`) y MoEs tipados con `TiposBase`.
- [x] 1.2 Actualizar `PuestoMandoPortable` con las 3 partes tipadas y 4 conexiones reales (`c_pmp_datos`, `c_pmp_rf`, `c_pmp_pwr_puesto`, `c_pmp_pwr_radio`) y simplificar `ConsolaPortableCPT` a caja negra (0 subpartes internas), preservando intactos `rfPortBLOS`, `rfPortLOS`, los MoEs y los 6 requisitos contractuales verificables con su `satisfy` único.

## 2. Ajuste de vistas en `Modelos/11_vistas.sysml`

- [x] 2.1 Actualizar los `doc` de `vistaEstructuraEstacionesControl` y `vistaConexionesPMP` en `Modelos/11_vistas.sysml` y retirar `vistaConexionesCPT`, sin modificar la cabecera ni el resto de vistas existentes.

## 3. Validación OpenSpec y Spec42

- [x] 3.1 Ejecutar `openspec validate simplificar-estaciones-control --strict` (0 errores, 0 avisos) y comprobar 0 partes sin tipar, 0 `{ true }` y satisfacción única global en `Modelos/*.sysml`.
- [x] 3.2 Ejecutar `spec42 check Modelos` (**0 errores y 0 avisos**) y `spec42 diagram Modelos --view <vista>` sobre el 100 % de las vistas declaradas en `Modelos/11_vistas.sysml` (incluidas `vistaEstructuraEstacionesControl`, `vistaConexionesPMP`, `vistaConexionesSoI`, `vistaConexionesComunicaciones` y `vistaRequisitos`).

## 4. Actualización de presentación visual (`entregables/estaciones-control/`)

- [x] 4.1 Regenerar los SVGs en `entregables/estaciones-control/img/` (`vistaEstructuraEstacionesControl.svg`, `vistaConexionesPMP.svg`, `vistaRequisitos.svg`, retirando el obsoleto `vistaConexionesCPT.svg`) y actualizar `entregables/estaciones-control/presentacion_estaciones_control.html` (6 diapositivas muy sintéticas acordes con la nueva arquitectura simplificada).

## Workflow follow-up

- Revisión por `@juanuniovi` de la simplificación y de la presentación.
- Archivar el cambio con `opsx-archive`, consolidando `openspec/specs/estaciones-control/spec.md`.
- Tras validación y confirmación del usuario: fusionar en `main` con `push` y eliminar la rama temporal.
