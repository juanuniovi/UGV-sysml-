# Tasks

## 1. Flujos, puertos y definición local de `SysReq` (`Modelos/04_2_navegacion.sysml`)

- [x] 1.1 Añadir `requirement def SysReq` en `SubsistemaNavegacion` con los atributos `pliego : String`, `prioridad : String` y `verificacion : String`, verificando mediante lectura que no se modifica `Modelos/00_tipos_base.sysml`.
- [x] 1.2 Revisar y tipar los flujos de vídeo en `DatosVideoCamaras` (resolución, tasa de cuadros, profundidad y espectro) y `PuertoVideoOptico` (dirección `out item`), verificando coherencia con `TiposBase` y `ScalarValues`.

## 2. Arquitectura lógica de 8 cámaras en `SubsistemaCamaras` (`Modelos/04_2_navegacion.sysml`)

- [x] 2.1 Definir `part def CamaraOpticaEsquina` (cobertura horizontal de esquina, alcance de profundidad, masa, consumo eléctrico, tasa de cuadros y puertos `puertoVideo`, `salidaVideoComms`, `powerInput`) y añadir `powerInput : ElectricalPowerPort` en `CamaraLateralImplementos` y `CamaraTermicaNocturna`, verificando la trazabilidad `dependency from CamaraOpticaEsquina to CamarasOpticas360;`.
- [x] 2.2 Reestructurar `SubsistemaCamaras` con las 8 cámaras lógicas (`camaraEsquinaDelanteraIzquierda`, `camaraEsquinaDelanteraDerecha`, `camaraEsquinaTraseraIzquierda`, `camaraEsquinaTraseraDerecha`, `camaraLateralIzquierda`, `camaraLateralDerecha`, `camaraTermicaDelantera`, `camaraTermicaTrasera`), sus atributos agregados verificables y `port powerInput : ElectricalPowerPort`.
- [x] 2.3 Conectar las 8 cámaras en `SubsistemaCamaras` hacia `salidaOptica`, `salidaTermica`, `salidaVideoTeleoperacion` y desde `powerInput`, verificando que los puertos externos de `SubsistemaCamaras` y `SistemaNavegacion` permanecen compatibles con `ModuloDeteccionEvasion` y `PlataformaUGV`.

## 3. Requisitos de sistema verificables `SR-CAM-*` y trazabilidad

- [x] 3.1 Definir los requisitos `SR-CAM-01` (4 cámaras ópticas de esquina para visión 360° en profundidad), `SR-CAM-02` (2 cámaras térmicas delantera y trasera) y `SR-CAM-03` (2 cámaras laterales de supervisión) como instancias `: SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`) y `require constraint` cuantitativa sobre `subject cam : SubsistemaCamaras`.
- [x] 3.2 Declarar las dependencias de derivación 1:1 (`dependency from SR_... to ReqConcienciaSituacionalVisionSensores;`) y de refinamiento (`dependency from SR_... to ...;`), junto con `satisfy` en un único nivel jerárquico dentro de `SubsistemaCamaras`, verificando que no hay `satisfy` duplicados ni alteraciones en `RGEN-09`, `RGEN-20`, `RGEN-22`, `RNAV-01` o `ROPE-06`.

## 4. Validación del modelo

- [x] 4.1 Ejecutar `openspec validate solucion-arquitectura-logica-camaras` y verificar que la propuesta y especificaciones pasan sin errores.
- [ ] 4.2 Validar la sintaxis completa del modelo y el renderizado de vistas con Spec42 (`spec42 check Modelos` y vistas `vistaEstructuraNavegacionControl`, `vistaConexionesNavegacionControl`, `vistaRequisitos` y vistas de plataforma); **pendiente**: `spec42` no está disponible en el `PATH` ni en `.vscode/extensions` de este entorno.

## Workflow follow-up

- Archivar el cambio (`opsx-archive`) una vez completadas y verificadas todas las tareas.
