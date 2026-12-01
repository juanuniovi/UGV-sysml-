## ADDED Requirements

### Requirement: Arquitectura lógica de 4 focos cardinales de 90-120 grados en SistemaIluminacion (RGEN-20)
El paquete `SubsistemaIluminacion` en `Modelos/04_3_iluminacion.sysml` SHALL descomponer `SistemaIluminacion` en 4 focos (`focoNorte`, `focoSur`, `focoEste`, `focoOeste` : `FocoIluminacion`), cada uno con apertura entre 90° y 120° para lograr cobertura perimetral de 360°, y trazabilidad `dependency` hacia `SistemaIluminacion`.

#### Scenario: Composición cardinal de 4 focos en SistemaIluminacion
- **WHEN** se inspecciona `SubsistemaIluminacion::SistemaIluminacion`
- **THEN** contiene `focoNorte`, `focoSur`, `focoEste` y `focoOeste` de tipo `FocoIluminacion` (con apertura `90.0` a `120.0` grados), cubriendo 360° en el perímetro del UGV

### Requirement: Regulación de intensidad modificable mediante ROS y enlaces internos
`Intensidad` y `SistemaIluminacion` SHALL soportar la modificación dinámica de intensidad (`0.0` a `100.0 %`) comandada desde ROS, distribuyendo `powerInput` y `entradaIntensidad` desde `SistemaIluminacion` a los 4 focos cardinales.

#### Scenario: Distribución de potencia y consigna ROS de intensidad a los 4 focos
- **WHEN** `SistemaIluminacion` recibe alimentación por `powerInput` y consigna de intensidad ROS por `entradaIntensidad`
- **THEN** enlaza ambos puertos con `focoNorte`, `focoSur`, `focoEste` y `focoOeste` sin alterar los puertos externos usados por `PlataformaUGV` y `SistemaControl`

### Requirement: Requisitos de sistema verificables SR-ILU trazados a Fase 1
El paquete `SubsistemaIluminacion` SHALL definir `SysReq` localmente y formalizar `SR-ILU-01` y `SR-ILU-02` `: SysReq` con redacción `"shall"`, metadatos (`pliego`, `prioridad`, `verificacion`), `require constraint` verificable, derivación 1:1 a `ReqConscienciaSituacionalIluminacion360`, refinamiento y `satisfy` único en `SistemaIluminacion`.

#### Scenario: Verificabilidad y trazabilidad de requisitos SR-ILU-*
- **WHEN** se inspeccionan `SR-ILU-01` y `SR-ILU-02` en `SubsistemaIluminacion`
- **THEN** ambos declaran `pliego = "RGEN-20"`, `prioridad`, `verificacion`, restricciones cuantitativas sobre `SistemaIluminacion`, derivación 1:1 a `ReqConscienciaSituacionalIluminacion360`, refinamiento y satisfacción única en `SistemaIluminacion`
