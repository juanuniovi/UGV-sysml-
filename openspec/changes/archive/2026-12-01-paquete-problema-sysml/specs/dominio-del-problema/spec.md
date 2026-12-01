# Spec Delta: dominio-del-problema

## Purpose
Formalizar en SysML v2 el Dominio del Problema (Fases 1 y 2) del Sistema UGV Lote 1 en `Modelos/00_problema.sysml` (`package Problema`), de forma ligera, concisa y trazable al pliego oficial, para habilitar las relaciones `dependency` de la Fase 3 sin dependencias circulares.

## ADDED Requirements

### Requirement: Aislamiento arquitectónico del paquete Problema
`Modelos/00_problema.sysml` SHALL declarar `package Problema` utilizando únicamente `private import ScalarValues::*;` y `private import TiposBase::*;`, sin importar ningún paquete de subsistema (`01`–`10`) ni añadir cláusulas `satisfy`, para evitar dependencias circulares y respetar la regla de satisfacción única.

#### Scenario: Comprobación de importaciones sin ciclos
- **WHEN** se inspecciona la cabecera de `Modelos/00_problema.sysml`
- **THEN** solo importa `ScalarValues::*` y `TiposBase::*`, permitiendo que cualquier archivo de solución (`01`–`09`) importe `Problema::*` sin ciclos

### Requirement: Contexto operacional caja negra del SoI (Fase 1)
`package Problema` SHALL definir el bloque caja negra `SistemaUGV_Problema` (SoI contractual del Lote 1, `Anexo I` §1.3) y el bloque `ContextoSistemaUGV` con sus actores humanos, sistemas externos, entorno e interfaces externas de alto nivel (`[INFO]`, `[PWR]`, `[MAT]`).

#### Scenario: Composición del contexto caja negra
- **WHEN** se inspecciona `Problema::ContextoSistemaUGV`
- **THEN** conecta `soi : SistemaUGV_Problema` con operadores (`OperadorPMP`, `OperadorCPT`), `MantenedorLogistica`, `UnidadesSuperiores`, `OtrosUxVExternos`, `VehiculosTripuladosYTropas`, `InfraestructuraComunicacionesYGNSS`, `MediosTransporteEstrategico` y `EntornoTerrenoYObstaculos`

### Requirement: Necesidades formales de los Stakeholders (SN_*)
`package Problema` SHALL definir en su nivel superior las 11 necesidades codificadas `SN_OPS_01`, `SN_MOD_01`, `SN_MOV_01`, `SN_ENE_01`, `SN_AUT_01`, `SN_NAV_01`, `SN_COM_01`, `SN_CON_01`, `SN_UXV_01`, `SN_LOG_01` y `SN_PRO_01` en correspondencia 1:1 con `entregables/Fase1/analisis_necesidad_UGV.md` y trazadas a las cláusulas del `Anexo I`.

#### Scenario: Resolución de símbolos SN_* para Fase 3
- **WHEN** un subsistema en Fase 3 referencia `Problema::SN_MOD_01` o cualquier otra de las 11 necesidades mediante `dependency`
- **THEN** el símbolo existe directamente en el nivel superior de `package Problema` y su `doc` coincide con la ficha de Fase 1 y el pliego oficial

### Requirement: Casos de Uso y funciones conceptuales del Lote 1 (Fases 1 y 2)
`package Problema` SHALL declarar los 7 casos de uso correspondientes a las misiones del Lote 1 (`Anexo I` §6) más el caso de uso de ciclo de misión (`ROPE-07`), junto con las funciones conceptuales de alto nivel (`action def Func_*`) necesarias como destino de refinamiento en Fase 3.

#### Scenario: Cobertura de misiones del Lote 1
- **WHEN** se listan los `use case def` de `package Problema`
- **THEN** figuran `UC_NRBQ`, `UC_ISTAR`, `UC_SAR_MEDEVAC`, `UC_TormentasInvernales`, `UC_TransporteLogistico`, `UC_SistemaNodriza`, `UC_MantenimientoPaz` y `UC_CicloMision`, respaldados por sus funciones conceptuales `Func_*`

### Requirement: Subsistemas Conceptuales de alto nivel (Fase 2)
`package Problema` SHALL definir los 10 subsistemas conceptuales de alto nivel agrupados en `ArquitecturaConceptualUGV` (`SubsistemaEstructuralConceptual` a `SubsistemaCargasMisionConceptual`) para que cada subsistema lógico de `01`–`08` pueda declarar su procedencia mediante `dependency` en Fase 3.

#### Scenario: Cobertura 1:1 con los subsistemas lógicos
- **WHEN** se revisa `Problema::ArquitecturaConceptualUGV`
- **THEN** contiene los 10 subsistemas conceptuales correspondientes a estructura, movilidad, energía/propulsión, control/autonomía, percepción/navegación, iluminación, comunicaciones, mando remoto, apoyo aéreo y cargas de misión

### Requirement: Medidas de Efectividad globales auditadas (MOE_01..MOE_18)
`package Problema` SHALL definir en su nivel superior los 18 `attribute def` `MOE_01` a `MOE_18` con sus tipos de `TiposBase`/`ScalarValues` y sus umbrales y objetivos literales del pliego (`RLT1-03..10`, `RGEN-06..19`, `RNAV-01`, `RCOM-02`, `RCOM-05`, `Contrato` §1), sin introducir cifras no auditadas.

#### Scenario: Resolución de símbolos MOE_* y fidelidad al pliego
- **WHEN** se consulta `Problema::MOE_01` a `Problema::MOE_18`
- **THEN** cada símbolo es referenciable desde `dependency`, respeta la disyunción «o» de `RGEN-14` y `RGEN-15`, el rango `3.500–7.000 kg` de `RLT1-06`, el objetivo `40 cm` de `RLT1-03.e` y la marca `[OPCIONAL]` en `RGEN-18/19` y `RCOM-05`

### Requirement: Vistas de lectura del Dominio del Problema en 11_vistas.sysml
`Modelos/11_vistas.sysml` SHALL incorporar las vistas `vistaContextoProblema` y `vistaArquitecturaConceptual` utilizando nombres cualificados (`Problema::...`) en `expose`, sin modificar la cabecera compartida de `import` ni las vistas existentes.

#### Scenario: Validación de vistas del problema
- **WHEN** se inspecciona `Modelos/11_vistas.sysml` y se valida el modelo con Spec42
- **THEN** las dos vistas nuevas exponen `Problema::ContextoSistemaUGV` y `Problema::ArquitecturaConceptualUGV` mediante nombres cualificados y no alteran ni rompen ninguna vista previa
