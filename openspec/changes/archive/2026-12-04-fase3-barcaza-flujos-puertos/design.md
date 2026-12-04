# Design

## Context

`Modelos/01_barcaza.sysml` ya dispone de conexiones IBD internas (`c_chasis_cabestrante`, `c_chasis_gancho`) pero usando el puerto genérico `MechanicalMountPort` sin dirección ni flujo tipado. Además, `CabestranteAutoRecuperacion` solo cuenta con puerto de potencia eléctrica (`powerInput`) y carece todavía de puerto de órdenes lógicas (`DataBusPort`) para su mando remoto en un vehículo no tripulado.

## Goals / Non-Goals

**Goals:**
- Definir `EsfuerzoTiroCabestrante` (`Fuerza`) y `EsfuerzoArrastreRemolque` (`Masa`) con puertos direccionales (`out item` + conjugado `~`).
- Conectar `cabestranteAutoRecuperacion` → `chasisProtegidoEnV` y `ganchoRemolqueSTANAG4101` → `chasisProtegidoEnV` usando esos puertos tipados.
- Exponer `controlCabestrante : DataBusPort` en `BarcazaEstructural` conectado a `cabestranteAutoRecuperacion.controlInput`.
- Preservar al 100 % los puertos de contorno usados por `Modelos/09_sistema_ugv.sysml` y lograr 0 errores / 0 avisos en Spec42 más renderizado limpio de `vistaEstructuraBarcaza`, `vistaConexionesBarcaza` y `vistaConexionesBarcazaRodaje`.

**Non-Goals:**
- Cambiar los tipos de puertos compartidos en `Modelos/00_tipos_base.sysml`.
- Editar `Modelos/04_1_control.sysml` o `Modelos/09_sistema_ugv.sysml` (se coordinan vía issues).

## Decisions

1. **Dirección de los esfuerzos estructurales internos:**
   - **Decisión:** El esfuerzo de tiro se origina en `CabestranteAutoRecuperacion` (`salidaEsfuerzoChasis : PuertoTiroCabestrante`, `out item`) y se transmite al bastidor `ChasisProtegidoEnV` (`entradaEsfuerzoCabestrante : ~PuertoTiroCabestrante`). De forma análoga, el esfuerzo de arrastre se transmite desde `GanchoRemolqueSTANAG` (`salidaEsfuerzoChasis : PuertoArrastreRemolque`) hacia `ChasisProtegidoEnV` (`entradaEsfuerzoGancho : ~PuertoArrastreRemolque`).
   - **Motivo:** Refleja la transmisión física real de cargas (acción del cabestrante/remolque sobre la estructura portante) y sigue exactamente el patrón `out item` / `~Puerto` exigido por `robotica26.dieecs.com/fase-3`.

2. **Puerto de control del cabestrante con `DataBusPort`:**
   - **Decisión:** Usar `TiposBase::DataBusPort` tanto en `CabestranteAutoRecuperacion::controlInput` como en `BarcazaEstructural::controlCabestrante`, igual que `TrenRodajeRuedas::controlBus` y `PlantaMotrizHibrida::controlBus`.
   - **Motivo:** Garantiza compatibilidad directa con `SistemaControl::dataBus` cuando `@EloySuarezCostales` y el equipo acuerden el enlace en `09_sistema_ugv.sysml`.

## Risks / Trade-offs

- **Cambio de nombre de puertos internos en `01_barcaza.sysml`:** Solo se utilizan internamente dentro de `01_barcaza.sysml` (ningún otro archivo los referencia); `vistaConexionesBarcaza` en `11_vistas.sysml` referencia únicamente los nombres de las conexiones (`c_chasis_cabestrante`, `c_chasis_gancho`), que se conservan idénticos, por lo que no hay ningún impacto en `11_vistas.sysml`.
