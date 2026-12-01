# Design

## Context

Ver `proposal.md` (sección *Why*) para el diagnóstico de partida. Este cambio constituye el tercer y último bloque del Issue `#23` sobre los archivos compartidos `Modelos/00_tipos_base.sysml`, `Modelos/09_sistema_ugv.sysml` y `Modelos/10_comportamiento.sysml`, con autorización expresa de `@juanuniovi` (`2026-12-01`) para corregir las restricciones de `RGEN-14`/`RGEN-15` y concretar los 4 requisitos cualitativos en `09_sistema_ugv.sysml`.

## Goals / Non-Goals

**Goals:**
- Ajustar `ReqAutonomiaTotalPlataforma` (`RGEN-14`) y `ReqAutonomiaModoElectrico` (`RGEN-15`) exactamente a la disyunción «o» del pliego oficial (`or`), y eliminar los 4 `require constraint { true }` de `Modelos/09_sistema_ugv.sysml`.
- Alinear `Modelos/10_comportamiento.sysml` con los tres ejes de modos definidos por `Anexo I` §3.10 (`RPVyA-01`) más el modo de propulsión (`RGEN-11`/`RGEN-13`), incorporando `ModoFueraDeLinea` (`ROPE-01.c`, `ROPE-07`).
- Ampliar `Modelos/00_tipos_base.sysml` con 5 magnitudes físicas adicionales (`Energia`, `Fuerza`, `Tiempo`, `Temperatura`, `Porcentaje`) con compatibilidad 100 % hacia atrás.

**Non-Goals:**
- No se añaden ítems direccionales (`in`/`out item`) a los 4 puertos genéricos de `00_tipos_base.sysml`, para evitar romper conexiones existentes en `03`, `05`, `06` y `09` antes de la Fase 3.
- No se edita `Modelos/11_vistas.sysml` ni ningún archivo de subsistema `01`–`08`.

## Decisions

### 1. Corrección de restricciones y atributos en `Modelos/09_sistema_ugv.sysml`
- **Decisión**: cambiar `and` → `or` en `ReqAutonomiaTotalPlataforma` y `ReqAutonomiaModoElectrico`; añadir en `PlataformaUGV` los atributos `resistenteAgentesAmbientales : Boolean`, `tempMinOperacionC : Temperatura`, `estibaAereaSTANAG3400 : Boolean`, `estibaTerrestreUNE12195 : Boolean`, `estabilidadPreservadaConYSinCarga : Boolean`, y en `SistemaUGVPesadoDual` los atributos `esNativoNoTripulado : Boolean`, `gobiernoRemotoPMP : Boolean`; actualizar los tipos de `velocidadRemolcadoKmh : Velocidad`, `profundidadVadeoM : Longitud`, `autonomiaTotalHoras : Tiempo`, `autonomiaTotalKm : Longitud`, `autonomiaElectricaHoras : Tiempo`, `autonomiaElectricaKm : Longitud` usando `TiposBase`!
- **Justificación**: elimina por completo los `{ true }` de `09_sistema_ugv.sysml`, aprovecha las magnitudes de `TiposBase` (todas `:>` de `Real`, 100 % compatibles con las comparaciones numéricas existentes) y mantiene intactas todas las partes, conexiones y cláusulas `satisfy`.

### 2. Cuatro máquinas de estados ortogonales y ligeras en `Modelos/10_comportamiento.sysml`
- **Decisión**: mantener el nombre `ModosOperacionUGVStateMachine` con los 4 estados operativos oficiales (`Apagado`, `ModoFueraDeLinea`, `ModoTeleoperado`, `ModoAutonomo`) y añadir las 3 máquinas ortogonales `ModoDeteccionStateMachine` (`NORMAL` / `SIGILOSO`), `ModoPropulsionStateMachine` (`HIBRIDO` / `ELECTRICO_SIGILOSO`) y `ModoAseguramientoCommsStateMachine` (`NORMAL` / `DEGRADADO`).
- **Justificación**: `VistasUGV::vistaModosOperacion` expone `ComportamientoUGV::ModosOperacionUGVStateMachine`, por lo que conservar su nombre mantiene la vista intacta en Spec42 mientras el paquete refleja fielmente `ROPE-01`, `ROPE-07`, `RGEN-09`, `RGEN-13`, `RCOM-03/04` y `RPVyA-01`.

### 3. Retrocompatibilidad estricta de `Modelos/00_tipos_base.sysml`
- **Decisión**: añadir únicamente `attribute def Energia :> Real;`, `Fuerza :> Real;`, `Tiempo :> Real;`, `Temperatura :> Real;` y `Porcentaje :> Real;`, sin modificar los 4 `port def`.
- **Justificación**: desbloquea los Issues `#24`–`#28` (p. ej. `Energia` en Planta Motriz `#25` y `Fuerza` en Barcaza `#24`) con cero riesgo de rotura en el resto del equipo.

### 4. Estrategia de validación
- Auditoría estática de llaves, tipos, símbolos y `satisfy` únicos + `openspec validate saneamiento-archivos-compartidos --strict`.
- Validación en Spec42 (`0 errores`, `0 avisos` y renderizado de `vistaRequisitos`, `vistaModosOperacion` y todas las demás vistas) en VS Code antes de fusionar a `main`.

## Risks / Trade-offs

- **[Renderizado de `vistaModosOperacion` tras actualizar estados de `ModosOperacionUGVStateMachine`]** → Mitigación: se mantiene la misma sintaxis `state def` / `entry; then ...` / `transition ... first ... then ...` ya validada en Spec42, y se verificará visualmente en VS Code antes de integrar en `main`.
- **[Edición de archivos compartidos (`00`, `09`, `10`)]** → Mitigación: cambios estrictamente acotados al Issue `#23` y revisados por `@juanuniovi` en rama dedicada antes del merge.
