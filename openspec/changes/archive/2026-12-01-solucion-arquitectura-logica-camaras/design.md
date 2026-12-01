# Design

## Context

Véase `proposal.md` para la motivación. Actualmente [04_2_navegacion.sysml](file:///C:/Users/mario/desktop/ugv/ugv-sysml-/Modelos/04_2_navegacion.sysml) modela `SubsistemaCamaras` en nivel conceptual con 4 partes (`camarasOpticas360 : CamarasOpticas360`, `camaraLateralIzquierda`, `camaraLateralDerecha` y `camaraTermicaNocturna : CamaraTermicaNocturna`). `Modelos/00_tipos_base.sysml` no define `SysReq` y es un archivo compartido sujeto a coordinación por *issue* (`AGENTS.md`).

## Goals / Non-Goals

**Goals:**
- Desplegar la arquitectura lógica de **8 cámaras** en `SubsistemaCamaras` (4 ópticas en esquina para cobertura 360° en profundidad, 2 térmicas delantera/trasera y 2 laterales).
- Definir `SysReq` localmente en `SubsistemaNavegacion` para formalizar requisitos verificables `SR-CAM-*` con `require constraint` sobre atributos cuantitativos con unidades.
- Establecer trazabilidad SysML v2 mediante `dependency from ... to ...` (derivación 1:1 a necesidad de Fase 1, refinamiento a elementos conceptuales/MoE y procedencia `procede de` de bloques lógicos) y `satisfy` en un único nivel jerárquico.
- Completar flujos, tipos y puertos (`powerInput : ElectricalPowerPort`, `PuertoVideoOptico` con `DatosVideoCamaras` tipado) preservando la interfaz externa de `SubsistemaCamaras` y `SistemaNavegacion`.

**Non-Goals:**
- No editar `Modelos/00_tipos_base.sysml`, `Modelos/09_sistema_ugv.sysml` ni `Modelos/11_vistas.sysml`.
- No modificar ni relajar los requisitos contractuales existentes (`ReqNavegacionGNSSDenegado`, `ReqDeteccionObstaculosModoSigiloso`, `ReqConcienciaSituacionalVisionSensores`, `ReqDeteccionEvasionObstaculos`).

## Decisions

1. **Definición local de `requirement def SysReq` en `SubsistemaNavegacion`**:
   - *Decisión*: Declarar `SysReq` en `Modelos/04_2_navegacion.sysml` con `attribute pliego : String; attribute prioridad : String; attribute verificacion : String;`.
   - *Alternativa descartada*: Añadirlo en `00_tipos_base.sysml` directamente, lo cual vulneraría la regla de archivos compartidos sin *issue* previo en `AGENTS.md`. Si más adelante el equipo acuerda centralizar `SysReq` en `TiposBase`, bastará con sustituir la definición local por el import.
2. **Descomposición de `CamarasOpticas360` en 4 `CamaraOpticaEsquina` + atributos agregados en `SubsistemaCamaras`**:
   - *Decisión*: Crear `part def CamaraOpticaEsquina` con atributos `anguloCoberturaHorizontalDeg : Real = 90.0` (o >= 90° con solape), `alcanceProfundidadMetros : Longitud`, `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `frecuenciaCuadrosHz : Real`, y conservar `CamarasOpticas360` como bloque conceptual de referencia para que las relaciones `dependency from CamaraOpticaEsquina to CamarasOpticas360;` (*procede de*) sean válidas en SysML v2 dentro del mismo paquete.
   - *Alternativa descartada*: Eliminar `CamarasOpticas360`, lo que impediría trazar la procedencia conceptual dentro del modelo.
   - *Agregación verificable*: `SubsistemaCamaras` expondrá atributos agregados (`numCamarasOpticasEsquina : Integer = 4`, `numCamarasTermicas : Integer = 2`, `numCamarasLaterales : Integer = 2`, `coberturaOpticaTotalDeg : Real = 360.0`, `alcanceProfundidadMinMetros : Longitud`, `alcanceTermicoMinMetros : Longitud`, `masaTotalKg : Masa`, `potenciaTotalWatts : Potencia`) para que las cláusulas `require constraint` de los `SR-CAM-*` evalúen directamente propiedades medibles del `subject cam : SubsistemaCamaras`.
3. **Requisitos `SR-CAM-*` (valores derivados de solución)**:
   - `SR-CAM-01`: Cobertura óptica 360° en profundidad mediante 4 cámaras de esquina (`coberturaOpticaTotalDeg >= 360.0` y `numCamarasOpticasEsquina == 4`, `pliego = "RGEN-22"`, `prioridad = "must"`, `verificacion = "ensayo"`), derivado de `ReqConcienciaSituacionalVisionSensores`.
   - `SR-CAM-02`: Redundancia térmica delantera y trasera (`numCamarasTermicas == 2` y `alcanceTermicoMinMetros >= 150.0`, derivado interno de solución, `pliego = "RGEN-22"`, `prioridad = "must"`, `verificacion = "ensayo"`), derivado de `ReqConcienciaSituacionalVisionSensores`.
   - `SR-CAM-03`: Supervisión lateral independiente de implementos (`numCamarasLaterales == 2`, `pliego = "RGEN-22"`, `prioridad = "must"`, `verificacion = "demostración"`), derivado de `ReqConcienciaSituacionalVisionSensores`.
   - *Nota*: Los umbrales numéricos concretos (p. ej. alcance mínimo o FPS) se rotularán explícitamente como valores derivados de diseño de solución interna y no como cifras contractuales del pliego.
4. **Satisfacción única (`AGENTS.md`)**:
   - Cada `SR-CAM-*` tendrá `subject cam : SubsistemaCamaras;` y se satisfará una única vez dentro de `SubsistemaCamaras` (`satisfy requirement : SR_... by camara...;` o `satisfy requirement : SR_...;` según corresponda), evitando duplicar `satisfy` en `SistemaNavegacion` o `PlataformaUGV`.
5. **Flujos y puertos**:
   - `DatosVideoCamaras` incorporará atributos tipados (`resolucionHorizontalPx : Integer`, `resolucionVerticalPx : Integer`, `tasaCuadrosHz : Real`, `incluyeProfundidad : Boolean`, `espectro : String`).
   - Cada cámara y `SubsistemaCamaras` incorporarán `port powerInput : ElectricalPowerPort;` (además de `puertoVideo : PuertoVideoOptico` y `salidaVideoComms : DataBusPort`), conectando `SubsistemaCamaras.powerInput` hacia las 8 cámaras.

## Risks / Trade-offs

- [Sintaxis de `dependency from ... to ...` y `requirement <'SR-CAM-01'>` en Spec42] → `spec42` no está disponible en este entorno; se seguirá estrictamente la sintaxis estándar SysML v2 (KerML/SysML v2 `dependency from X to Y;` y `requirement <'ID'> nombre : SysReq { ... }`) y se dejará documentada la validación pendiente con `spec42 check Modelos` y renderizado de vistas.
- [Compatibilidad de nombres con especificaciones previas] → Mantener `CamarasOpticas360` en el paquete como bloque conceptual de referencia y mantener intactos los puertos externos de `SubsistemaCamaras` (`salidaOptica`, `salidaTermica`, `salidaVideoTeleoperacion`) evita romper `SistemaNavegacion` y `PlataformaUGV`.
