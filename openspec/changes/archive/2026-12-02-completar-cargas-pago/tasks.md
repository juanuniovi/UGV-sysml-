# Tasks

## 1. Completado minimalista de `Modelos/08_cargas_pago.sysml` (`SubsistemaCargasPago`)

- [x] 1.1 Ampliar `abstract part def CargaPagoModular` con MoEs (`potenciaNominalWatts`, `tiempoIntercambioMin`) y atributos verificables (`puntoInterfazAsignado`, `identificadorCP`, `interfazNormalizadaRGEN28`, `esIntercambiable`), incorporar `ReqInterfazNormalizadaCargaPago` (`RGEN-28`) y `ReqCompatibilidadPuntoInterfazSuperior` (`RLT1-13`) sin `{ true }`, preservar verbatim `ReqMasaMaximaModulo` (`RLT1-07`) y declarar las 3 cláusulas `satisfy` únicas dentro de `CargaPagoModular`.
- [x] 1.2 Depurar `Modulo_ISTAR` (`CP-05`, PI-2), `Modulo_Logistico` (`CP-07`, PI-3, `potenciaNominalWatts = 0.0`) y `Modulo_MEDEVAC` (`CP-08`, PI-3) como bloques caja negra fieles al pliego (retirando las 7 subpartes sin tipar de maqueta no exigidas por `RLT1-13`), añadir sus MoEs propios y redefinir `:>> puntoInterfazAsignado` e `:>> identificadorCP`, conservando la trazabilidad en `doc` y la cabecera `RGEN-28, RLT1-13` sin `RLT1-12` ni `RLT1-14`.

## 2. Vista propia en `Modelos/11_vistas.sysml`

- [x] 2.1 Añadir al final de `VistasUGV` en `Modelos/11_vistas.sysml` (sin tocar cabecera ni las 17 vistas previas) la vista propia `vistaEstructuraCargasPago` con `expose SubsistemaCargasPago::*;`.

## 3. Verificación OpenSpec, auditoría estática y Spec42

- [x] 3.1 Ejecutar `openspec validate completar-cargas-pago --strict` (0 errores, 0 avisos) y verificar estáticamente `Modelos/08_cargas_pago.sysml` y `Modelos/11_vistas.sysml`: 0 partes sin tipar, 0 `require constraint { true }`, satisfacción única global en `Modelos/*.sysml` y compatibilidad de puertos con `Modelos/09_sistema_ugv.sysml`.
- [x] 3.2 Ejecutar `spec42 check Modelos` (**0 errores y 0 avisos**) y `spec42 diagram Modelos --view <vista>` sobre las **18 vistas** resultantes (17 previas + 1 nueva), verificando especialmente `vistaEstructuraCargasPago`, `vistaConexionesSoI`, `vistaConexionesPlantaMotrizSistema` y `vistaRequisitos`.

## 4. Presentación visual y seguimiento (`entregables/cargas-pago/` y `docs/`)

- [x] 4.1 Exportar los SVGs con `spec42 diagram` (`vistaEstructuraCargasPago`, `vistaConexionesSoI`, `vistaRequisitos`), incorporar fotografías reales de referencia en `entregables/cargas-pago/img/` y crear `entregables/cargas-pago/presentacion_cargas_pago.html` (muy visual, 6 diapositivas, zoom/pan interactivo).
- [x] 4.2 Actualizar `docs/plan_cierre_fases_1_2.md` registrando el Issue `#30`.

## Workflow follow-up

- Revisión por `@juanuniovi` del modelo simplificado, vista y presentación visual.
- Archivar el cambio con `opsx-archive`, consolidando `openspec/specs/cargas-pago-modulares/spec.md`.
- Tras validación y confirmación del usuario: cerrar Issue `#30`, fusionar en `main` con `push` y eliminar la rama temporal.
