# Proposal

## Why

En la Fase de Solución de ingeniería de sistemas, la arquitectura conceptual actual de `SubsistemaCamaras` en `Modelos/04_2_navegacion.sysml` (un único bloque `CamarasOpticas360`, dos cámaras laterales y una única cámara térmica) necesita detallarse en una **arquitectura lógica verificable**. Para cubrir el perímetro completo del UGV sin puntos ciegos y aportar redundancia térmica delantera/trasera, la solución elegida despliega **8 cámaras**: 2 de supervisión lateral, 2 térmicas (delantera y trasera) y 4 cámaras ópticas normales ubicadas en cada esquina del UGV para adquirir conjuntamente visión 360° en profundidad, respaldadas por requisitos de sistema verificables (`SR-*`) trazados a la Fase 1.

## What Changes

- **Definición base local `SysReq` en `Modelos/04_2_navegacion.sysml`**: Incorporación de `requirement def SysReq` con atributos `pliego : String`, `prioridad : String` (`"must"` | `"desirable"` | `"nice to have"`) y `verificacion : String` (`"inspección"` | `"análisis o simulación"` | `"demostración"` | `"ensayo"`), manteniendo intacto el archivo compartido `Modelos/00_tipos_base.sysml` (conforme a la regla de coordinación de `AGENTS.md`).
- **Arquitectura lógica de 8 cámaras en `SubsistemaCamaras` (`Modelos/04_2_navegacion.sysml`)**:
  - **4 cámaras ópticas normales de esquina** (`camaraEsquinaDelanteraIzquierda`, `camaraEsquinaDelanteraDerecha`, `camaraEsquinaTraseraIzquierda`, `camaraEsquinaTraseraDerecha` de tipo `CamaraOpticaEsquina`) sustituyendo/refinando la abstracción conceptual `CamarasOpticas360`, de modo que la suma de sus campos de visión horizontales alcance cobertura 360° en profundidad.
  - **2 cámaras térmicas** (`camaraTermicaDelantera` y `camaraTermicaTrasera` de tipo `CamaraTermicaNocturna`), frente a la cámara térmica única conceptual previa.
  - **2 cámaras de supervisión lateral** (`camaraLateralIzquierda` y `camaraLateralDerecha` de tipo `CamaraLateralImplementos`), preservadas y completadas con puertos tipados.
  - Trazabilidad estructural explícita `dependency from ... to ...` (*procede de*) hacia los elementos conceptuales previos de `SubsistemaNavegacion`.
- **Revisión de puertos, flujos y conexiones**:
  - Revisión de `item def` y `port def` en `SubsistemaNavegacion` para que los flujos de datos de vídeo óptico/profundidad, vídeo térmico, teleoperación y alimentación eléctrica (`powerInput : ElectricalPowerPort`) tengan tipo, atributos/unidades y dirección explícita (`out item` / `~Puerto`), conectando las 8 cámaras con `salidaOptica`, `salidaTermica` y `salidaVideoTeleoperacion`.
- **Requisitos del sistema verificables (`SR-CAM-*`)**:
  - Definición de requisitos `SR-CAM-* : SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`), restricciones formales verificables (`require constraint { ... }`), trazabilidad 1:1 de derivación (`dependency from <SR> to <Necesidad_Fase1>`) y refinamiento (`dependency from <SR> to <Elemento_Problema>`), y relación `satisfy` en un único nivel jerárquico dentro de `SubsistemaCamaras`.
- **Alcance y exclusiones**:
  - Quedan intactos todos los requisitos contractuales existentes (`RGEN-09`, `RGEN-20`, `RGEN-22`, `RNAV-01`, `ROPE-06`) y los puertos externos de `SistemaNavegacion` (`salidaOptica`/`salidaObstaculos`, `salidaVideoTeleoperacion`, etc.) para no afectar a `Modelos/09_sistema_ugv.sysml` ni a `Modelos/11_vistas.sysml`.
  - No se modifica `Modelos/00_tipos_base.sysml` en este cambio.

## Capabilities

### New Capabilities
<!-- Ninguna capacidad nueva; se amplía la especificación del subsistema de navegación. -->

### Modified Capabilities
- `subsistema-navegacion`: Descomposición lógica de `SubsistemaCamaras` en 8 cámaras (2 laterales, 2 térmicas delantera/trasera y 4 ópticas en esquina para visión 360° en profundidad), revisión de puertos/flujos y formalización de requisitos de sistema verificables `SR-CAM-* : SysReq` trazados a Fase 1.

## Impact

- **Archivo afectado**: `Modelos/04_2_navegacion.sysml` (subsistema propiedad del usuario; sin cambios en archivos compartidos ni en otros subsistemas).
- **Requisitos relacionados**: `RGEN-22` (`ReqConcienciaSituacionalVisionSensores`), `RGEN-20` (`ReqConscienciaSituacionalIluminacion360`), `RGEN-09` (`ReqDeteccionObstaculosModoSigiloso`), `ROPE-06` (`ReqDeteccionEvasionObstaculos`). Ningún requisito contractual existente se modifica ni relaja; los valores numéricos de `SR-CAM-*` (cobertura angular por esquina, número de cámaras y alcance) se documentan como requisitos derivados de diseño interno de la solución elegida, sin atribuir cifras inventadas al pliego oficial.
- **Compatibilidad**: Los puertos externos de `SubsistemaCamaras` (`salidaOptica`, `salidaTermica`, `salidaVideoTeleoperacion`) y de `SistemaNavegacion` permanecen compatibles con `ModuloDeteccionEvasion` y `PlataformaUGV`.
