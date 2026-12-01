# Tasks

## 1. Desarrollo de `Modelos/06_estaciones_control.sysml` (`SubsistemaEstacionesControl`)

- [x] 1.1 Definir los `part def` tipados con `TiposBase` (`SelectorModoDeteccion`, `MandosYPantallaCPT`, `EstacionTrabajoRugerizada` sin `chassisMount`, `PergolaYAuxiliaresDespliegue` sin puerto mecánico artificial y `GrupoGeneradorAuxiliar`) y enriquecer los bloques existentes (`RadioEnlaceLOSCPT`, `InterfazGraficaLinux`, `PantallaTactilMision`, `TerminalRadioBLOSPMP`) con puertos reales (`inModoDeteccion`, `powerInput` en PMP, `hostBus`) y atributos MoE.
- [x] 1.2 Tipar todas las subpartes de `PuestoMandoPortable` (7 subpartes, 8 conexiones reales sin `c_pmp_soporte`) y simplificar `ConsolaPortableCPT` (Consola Portable de Teleoperación) a 3 bloques (`mandosYPantalla`, `selectorModoDeteccionSigiloso`, `radioEnlaceLOS`) con 4 conexiones directas (`c_cpt_mando`, `c_cpt_modo_sigiloso`, `c_cpt_video`, `c_cpt_rf`), añadiendo MoEs y atributos verificables y preservando `rfPortBLOS` y `rfPortLOS`.
- [x] 1.3 Incorporar los 6 requisitos contractuales verificables sin `{ true }` (`ReqSupervisionYModosPMP`, `ReqTeleoperacionYVideoUAVPMP`, `ReqPortabilidadYArquitecturaPMP`, `ReqConmutacionModoDeteccionPMP`, `ReqTeleoperacionYVideoUAVCPT`, `ReqConmutacionModoDeteccionCPT`) y sus cláusulas `satisfy` únicas dentro de `PuestoMandoPortable` y `ConsolaPortableCPT`, actualizando el `doc` de cabecera con `Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09` (sin duplicar `RGEN-04`).

## 2. Vistas propias en `Modelos/11_vistas.sysml`

- [x] 2.1 Añadir al final de `VistasUGV` en `Modelos/11_vistas.sysml` (sin tocar la cabecera compartida ni las 14 vistas previas) las 3 vistas propias usando nombres cualificados en `expose`: `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y `vistaConexionesCPT`.

## 3. Verificación de trazabilidad, OpenSpec y Spec42

- [x] 3.1 Ejecutar `openspec validate desarrollar-estaciones-control --strict` (0 errores, 0 avisos) y comprobar estáticamente `Modelos/06_estaciones_control.sysml` y `Modelos/11_vistas.sysml`: 0 partes sin tipar, 0 `require constraint { true }`, satisfacción única global en `Modelos/*.sysml` y compatibilidad de puertos con `Modelos/09_sistema_ugv.sysml`.
- [x] 3.2 Ejecutar `spec42 check Modelos` (**0 errores y 0 avisos**) y `spec42 diagram Modelos --view <vista>` sobre las **17 vistas** resultantes (14 previas + 3 nuevas), verificando especialmente `vistaRequisitos`, `vistaConexionesSoI`, `vistaConexionesComunicaciones`, `vistaEstructuraEstacionesControl`, `vistaConexionesPMP` y `vistaConexionesCPT`.

## Workflow follow-up

- Revisión por `@juanuniovi` y puesta en común con el equipo del Bloque 1 (`06_estaciones_control.sysml` + sus 3 vistas).
- Archivar este cambio con `opsx-archive` para consolidar `openspec/specs/estaciones-control/spec.md`.
- A continuación, iniciar el **Bloque 2** (`completar-cargas-pago`) para `Modelos/08_cargas_pago.sysml` + sus 4 vistas y cierre del Issue `#28`.
