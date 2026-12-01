# Design

## Context

Véase `proposal.md`. [04_3_iluminacion.sysml](file:///C:/Users/mario/desktop/ugv/ugv-sysml-/Modelos/04_3_iluminacion.sysml) define `SistemaIluminacion`, `PuertoIntensidadIluminacion` (importado por `04_1_control.sysml`), `Intensidad` y `ReqConscienciaSituacionalIluminacion360` (`RGEN-20`).

## Goals / Non-Goals

**Goals:**
- Descomponer `SistemaIluminacion` en 4 focos cardinales (`focoNorte`, `focoSur`, `focoEste`, `focoOeste` : `FocoIluminacion`) con apertura `90.0`–`120.0` grados para cobertura 360°.
- Garantizar la regulación de intensidad modificable vía ROS (`0.0`–`100.0 %`) en `Intensidad`, `FocoIluminacion` y `SistemaIluminacion`.
- Formalizar `SR-ILU-01` y `SR-ILU-02` `: SysReq` con `require constraint`, `dependency` hacia Fase 1 y `satisfy` único en `SistemaIluminacion`.

**Non-Goals:**
- No editar `00_tipos_base.sysml`, `04_1_control.sysml`, `09_sistema_ugv.sysml` ni `11_vistas.sysml`.
- No duplicar el `satisfy` de `ReqConscienciaSituacionalIluminacion360`.

## Decisions

1. **Bloque `FocoIluminacion` y 4 instancias cardinales**:
   - `part def FocoIluminacion` con `anguloHazMinDeg : Real = 90.0`, `anguloHazMaxDeg : Real = 120.0`, `intensidadRegulableROS : Boolean = true`, `rangoRegulacionMinPorcentaje : Real = 0.0`, `rangoRegulacionMaxPorcentaje : Real = 100.0`, `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `flujoLuminosoLumenes : Real`, `alcanceEfectivoMetros : Longitud`, `port powerInput : ElectricalPowerPort;` y `port entradaIntensidad : ~PuertoIntensidadIluminacion;`.
   - Trazabilidad: `dependency from FocoIluminacion to SistemaIluminacion; // procede de`.
2. **Enlaces internos en `SistemaIluminacion`**:
   - `connection` de `powerInput` hacia los 4 focos y `binding` de `entradaIntensidad` hacia `foco*.entradaIntensidad`, preservando la firma externa de `SistemaIluminacion`.
3. **Requisitos `SR-ILU-*`**:
   - `SR-ILU-01`: `numFocos == 4 and anguloFocoMinDeg >= 90.0 and anguloFocoMaxDeg <= 120.0 and anguloCoberturaDeg >= 360.0` (`pliego = "RGEN-20"`, `prioridad = "must"`, `verificacion = "ensayo"`).
   - `SR-ILU-02`: `intensidadModificableROS and rangoRegulacionMinPorcentaje == 0.0 and rangoRegulacionMaxPorcentaje == 100.0` (`pliego = "RGEN-20"`, `prioridad = "must"`, `verificacion = "demostración"`).

## Risks / Trade-offs

- [Validación en Spec42 diferida] → `spec42` no está disponible en este entorno; se documentará la validación pendiente en `tasks.md`.
