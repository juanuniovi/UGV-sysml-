# Proposal

## Why

En la Fase de Solución de ingeniería de sistemas, `SistemaIluminacion` en `Modelos/04_3_iluminacion.sysml` sigue modelado como un bloque único conceptual sin descomposición interna de luminarias. Para materializar la cobertura perimetral de 360° y la regulación de intensidad desde ROS 2 (`ComputadorAutonomia` en `04_1_control.sysml`), la solución elegida despliega **4 focos cardinales** (uno en cada punto cardinal del UGV) con haz de **90° a 120°** cada uno y control de intensidad modificable vía ROS, respaldados por requisitos verificables `SR-ILU-*`.

## What Changes

- **Definición base local `SysReq` en `Modelos/04_3_iluminacion.sysml`**: Declaración local de `requirement def SysReq` (`pliego`, `prioridad`, `verificacion`) para no modificar el archivo compartido `Modelos/00_tipos_base.sysml`.
- **Arquitectura lógica de 4 focos cardinales en `SistemaIluminacion` (`Modelos/04_3_iluminacion.sysml`)**:
  - Definición de `part def FocoIluminacion` (apertura de haz 90°–120°, regulación de intensidad vía ROS `0.0`–`100.0 %`, MoEs de masa, potencia, flujo luminoso y alcance, y puertos `powerInput` y `entradaIntensidad`).
  - Descomposición de `SistemaIluminacion` en 4 instancias cardinales: `focoNorte`, `focoSur`, `focoEste` y `focoOeste`, con trazabilidad `dependency from FocoIluminacion to SistemaIluminacion;` (*procede de*).
  - Revisión del flujo `Intensidad` (incorporando `origenControl : String` / unidad porcentual) y distribución interna de `powerInput` y `entradaIntensidad` a los 4 focos.
- **Requisitos del sistema verificables (`SR-ILU-*`)**:
  - `SR-ILU-01`: Cobertura perimetral 360° mediante 4 focos cardinales de 90°–120°.
  - `SR-ILU-02`: Regulación de intensidad luminosa (`0.0`–`100.0 %`) modificable con ROS.
  - Derivación 1:1 hacia `ReqConscienciaSituacionalIluminacion360` (`RGEN-20`), refinamiento hacia `SistemaIluminacion`/`Intensidad` y `satisfy` único en `SistemaIluminacion`.
- **Alcance y exclusiones**:
  - Se preservan intactos `ReqConscienciaSituacionalIluminacion360` (`RGEN-20`), su `satisfy` único en `SistemaIluminacion`, y los puertos externos `powerInput` y `entradaIntensidad` consumidos por `04_1_control.sysml`, `09_sistema_ugv.sysml` y `11_vistas.sysml`.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se amplía la especificación del subsistema de iluminación. -->

### Modified Capabilities
- `subsistema-iluminacion`: Descomposición lógica de `SistemaIluminacion` en 4 focos cardinales (90°–120° cada uno para 360°), regulación de intensidad modificable con ROS y requisitos verificables `SR-ILU-*`.

## Impact

- **Archivo afectado**: `Modelos/04_3_iluminacion.sysml` (propiedad del usuario; sin cambios en `04_1_control.sysml`, `09_sistema_ugv.sysml`, `11_vistas.sysml` ni `00_tipos_base.sysml`).
- **Requisitos relacionados**: `RGEN-20` (`ReqConscienciaSituacionalIluminacion360`), `ROPE-01`, `ROPE-02`. No se modifica ni relaja el requisito contractual; los parámetros de los 4 focos (90°–120°) y regulación ROS se documentan como derivados de diseño de solución interna.
- **Compatibilidad**: Se conservan los puertos externos `powerInput` y `entradaIntensidad : ~PuertoIntensidadIluminacion`.
