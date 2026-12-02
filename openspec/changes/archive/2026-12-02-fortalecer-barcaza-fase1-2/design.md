# Design

## Context

`Modelos/01_barcaza.sysml` define actualmente `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion`, `GanchoRemolqueSTANAG` y el bloque principal `BarcazaEstructural` con 6 puertos mecánicos ya conectados desde `Modelos/09_sistema_ugv.sysml`. Sin embargo, las subpiezas no tienen puertos ni conexiones internas, dos requisitos usan `require constraint { true }`, algunos atributos usan `Real` sin tipar con `TiposBase`, falta el flujo funcional de Fase 2 y no existen vistas propias en `Modelos/11_vistas.sysml`.

Este diseño cubre exclusivamente el Punto 1 del issue `#24` (`01_barcaza.sysml` y sus vistas propias en `11_vistas.sysml`), manteniendo intactos los archivos ajenos y compartidos.

## Goals / Non-Goals

**Goals:**
- Eliminar todos los `require constraint { true }` de `01_barcaza.sysml` sustituyéndolos por expresiones verificables trazadas al pliego (`RGEN-03`, `RGEN-10`, `RLT1-14`, `RGEN-23`, `RGEN-26`, `RGEN-28`, `RLT1-06`).
- Incorporar MoEs y atributos físicos tipados con `TiposBase` (`Masa`, `Longitud`, `Fuerza`, `Potencia`).
- Modelar el IBD interno completo de `BarcazaEstructural` diferenciando `connection` (entre subcomponentes hermanos) y `binding` (hacia los puertos de contorno).
- Preparar el puerto eléctrico `powerInputCabestrante : ElectricalPowerPort` para el cabestrante motorizado, dejando documentada la dependencia externa con `03_planta_motriz.sysml` (`@cesarbobes`) y `09_sistema_ugv.sysml`.
- Incorporar el flujo funcional `SoportarYProtegerEstructura` (`action def` + `perform action`) y las vistas propias `vistaEstructuraBarcaza` (BDD) y `vistaConexionesBarcaza` (IBD) en `Modelos/11_vistas.sysml`.
- Garantizar 0 errores y 0 avisos en `spec42 check Modelos` y el renderizado del 100 % de las vistas.

**Non-Goals:**
- Modificar `Modelos/02_tren_rodaje.sysml` (se hará en el siguiente bloque incremental del issue `#24`).
- Modificar `Modelos/00_tipos_base.sysml`, `Modelos/03_planta_motriz.sysml` o `Modelos/09_sistema_ugv.sysml`.
- Introducir requisitos `SR-*` o enlaces `dependency` de Fase 3 (corresponden a la fase posterior una vez cerradas Fases 1 y 2).

## Decisions

1. **`ChasisProtegidoEnV` como núcleo estructural del IBD interno:**
   - **Decisión:** `ChasisProtegidoEnV` declara los puertos de anclaje interno (`anclajeCabestrante`, `anclajeGanchoRemolque`) y los 6 puertos de montaje estructural hacia el exterior (`rodajeMount`, `powertrainMount`, `avionicaMount`, `interfazFrontalCarga`, `interfazSuperiorCarga`, `interfazTraseraCarga`).
   - **Motivo:** Físicamente todos los subsistemas y cargas se atornillan al bastidor/chasis en V. En `BarcazaEstructural` se unen `chasisProtegidoEnV` con `cabestranteAutoRecuperacion` y `ganchoRemolqueSTANAG4101` mediante `connection`, y se propagan los 6 puertos externos existentes mediante `binding` (`bind`). Esto sigue el mismo patrón ya validado en Spec42 en `04_1_control.sysml`.
   - **Compatibilidad:** Los 6 puertos externos de `BarcazaEstructural` conservan exactamente su nombre y tipo (`MechanicalMountPort`), por lo que `09_sistema_ugv.sysml` no sufre ningún impacto.

2. **Puerto eléctrico del cabestrante sin tocar archivos ajenos:**
   - **Decisión:** Añadir `port powerInput : ElectricalPowerPort;` en `CabestranteAutoRecuperacion`, exponer `port powerInputCabestrante : ElectricalPowerPort;` en `BarcazaEstructural` y enlazarlos con `binding b_barcaza_power_cabestrante`.
   - **Motivo:** Refleja correctamente que el cabestrante es motorizado y prepara la interfaz de la barcaza sin editar `03_planta_motriz.sysml` ni `09_sistema_ugv.sysml`. La conexión en la plataforma se coordinará mediante issue dirigido a `@cesarbobes` (tras confirmación del usuario).

3. **Tipado estricto con `TiposBase` y distinción contractual vs. derivado interno:**
   - **Decisión:** Cambiar `capacidadTiroKN` de `Real` a `Fuerza`, añadir `masaKg : Masa` en los 3 subcomponentes, dimensiones envolventes (`Longitud`) en `ChasisProtegidoEnV` y `BarcazaEstructural`, `potenciaConsumoKW : Potencia` en `CabestranteAutoRecuperacion`, y `capacidadArrastreKg : Masa` en `GanchoRemolqueSTANAG`.
   - **Motivo:** Cumple las reglas de `openspec/config.yaml` y `AGENTS.md`. Los umbrales `nivelProteccionSTANAG >= 1` y `capacidadTiroKN >= 50.0` se rotulan expresamente en sus docstrings como *Requisitos derivados de diseño interno* porque el pliego no fija ese número concreto.

4. **Flujo funcional de Fase 2:**
   - **Decisión:** Definir `action def SoportarYProtegerEstructura` con tres acciones secuenciales/coordinadas (`soportarCargasYSubsistemas`, `protegerCascoEnV`, `ejecutarRecuperacionYRemolque`) e instanciarla con `perform action soportarYProteger : SoportarYProtegerEstructura;` dentro de `BarcazaEstructural`.
   - **Motivo:** Alinea `01_barcaza.sysml` con `Problema::Func_SoportarYProteger` y prepara la trazabilidad para Fase 3.

5. **Vistas propias en `Modelos/11_vistas.sysml`:**
   - **Decisión:** Añadir al final del archivo `vistaEstructuraBarcaza : GeneralView` (exponiendo `SubsistemaBarcaza::*` con filtro de partes y puertos) y `vistaConexionesBarcaza : InterconnectionView` (exponiendo `SubsistemaBarcaza::BarcazaEstructural`), sin tocar los `import` de la cabecera compartida.
   - **Estrategia de validación:** Ejecutar `spec42 check Modelos`, `spec42 diagram Modelos` y `spec42 diagram Modelos --view <vista>` sobre todas las vistas declaradas, verificando 0 errores, 0 avisos y renderizado completo.

## Risks / Trade-offs

- **Riesgo de incompatibilidad de `binding` en vistas IBD de Spec42:** En algunas versiones de Spec42 un `binding` en la frontera puede renderizarse de forma distinta a `connection`. **Mitigación:** Validar explícitamente el renderizado de `vistaConexionesBarcaza` y `vistaConexionesPlataforma` con `spec42 diagram Modelos --view ...` durante `opsx-apply` y ajustar a `connection` si Spec42 arrojara algún aviso.
- **Puerto `powerInputCabestrante` aún sin conectar en `09_sistema_ugv.sysml`:** Es un puerto de interfaz preparado pero no conectado todavía en la plataforma hasta que se resuelva el issue de coordinación con Planta Motriz. En SysML v2 / Spec42 un puerto externo no conectado en el ensamblado es totalmente válido y no genera errores.
