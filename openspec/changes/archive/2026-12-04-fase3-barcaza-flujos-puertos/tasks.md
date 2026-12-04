# Tasks

## 1. Ítems de flujo, puertos con dirección y control del cabestrante en `Modelos/01_barcaza.sysml`

- [x] 1.1 Declarar `item def EsfuerzoTiroCabestrante` (`fuerzaTiroKN : Fuerza`), `item def EsfuerzoArrastreRemolque` (`cargaArrastreKg : Masa`), `port def PuertoTiroCabestrante` (`out item`) y `port def PuertoArrastreRemolque` (`out item`) en `Modelos/01_barcaza.sysml`.
- [x] 1.2 Actualizar los puertos internos de `ChasisProtegidoEnV`, `CabestranteAutoRecuperacion` y `GanchoRemolqueSTANAG` con los puertos tipados/conjugados (`~`), añadir `controlInput : DataBusPort` en `CabestranteAutoRecuperacion` y `controlCabestrante : DataBusPort` en `BarcazaEstructural`, y actualizar `c_chasis_cabestrante`, `c_chasis_gancho` y añadir `c_barcaza_ctrl_cabestrante`.

## 2. Validación con Spec42, plan personal e issues de coordinación

- [x] 2.1 Ejecutar `spec42 check Modelos` y verificar **0 errores y 0 avisos**.
- [x] 2.2 Renderizar con Spec42 `vistaEstructuraBarcaza`, `vistaConexionesBarcaza` (verificando 1x por bloque y 0 duplicados) y `vistaConexionesBarcazaRodaje`.
- [x] 2.3 Actualizar el Bloque 3B en `plan_personal_fase3_JEV.md` (ignorado por Git) con el guion corto para explicar al profesor.
- [x] 2.4 Publicar (previa confirmación del usuario) el issue a `@EloySuarezCostales` por el control del cabestrante (#32) y el issue al equipo por `c_power_cabestrante` en `09_sistema_ugv.sysml` (#33).

## Workflow follow-up

- Revisar el resultado del Bloque 3B con el usuario y archivar (`opsx-archive`) antes de pasar al Bloque 3C (`02_tren_rodaje.sysml`).
