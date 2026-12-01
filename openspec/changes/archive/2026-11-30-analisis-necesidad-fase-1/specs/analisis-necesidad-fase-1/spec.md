# Spec Delta: analisis-necesidad-fase-1

## Purpose
Establecer los requisitos de contenido, trazabilidad al pliego oficial y coherencia documental de la ficha de Análisis de la Necesidad y del Diagrama de Contexto de la Fase 1 (*Black Box* / Dominio del Problema) del Sistema UGV (Lote 1 — Ruedas).

## ADDED Requirements

### Requirement: Ubicación única y metadatos vigentes de la ficha de Fase 1
La ficha oficial de Análisis de la Necesidad SHALL mantenerse en una única ubicación canónica (`entregables/Fase1/analisis_necesidad_UGV.md`), referenciada desde `docs/plan_cierre_fases_1_2.md`, con los 5 integrantes operativos vigentes y sin enlaces rotos ni referencias a documentos inexistentes.

#### Scenario: Verificación de autoría y enlaces
- **WHEN** se revisa `entregables/Fase1/analisis_necesidad_UGV.md` y `docs/plan_cierre_fases_1_2.md`
- **THEN** la ficha lista a los 5 integrantes oficiales, no contiene referencias rotas y `docs/plan_cierre_fases_1_2.md` apunta a `entregables/Fase1/analisis_necesidad_UGV.md` sin duplicar el documento en `docs/`

### Requirement: Alcance y frontera explícita del Sistema de Interés (Lote 1)
La ficha SHALL definir explícitamente qué elementos pertenecen al Sistema de Interés del Lote 1 (`Anexo I` §1.3), qué sistemas y entorno quedan fuera del SoI, y qué queda excluido del proyecto académico, incluyendo las 5 cargas obligatorias (`CP-01`, `CP-04`, `CP-09`, `CP-10`, `CP-14`) más las 3 opcionales representativas modeladas (`CP-05`, `CP-07`, `CP-08`).

#### Scenario: Comprobación de frontera y exclusiones
- **WHEN** se inspecciona la sección de alcance y frontera de `entregables/Fase1/analisis_necesidad_UGV.md`
- **THEN** distingue claramente los componentes internos del SoI (UGV de ruedas, UAV de apoyo, PMP, CPT, auxiliares y las cargas en alcance) de los sistemas externos y excluye expresamente el Lote 2 (cadenas), las cargas opcionales restantes, la ejecución física de pruebas y las cláusulas administrativas

### Requirement: Partes interesadas depuradas del pliego oficial
La tabla de *stakeholders* SHALL incluir únicamente personas, roles y organizaciones reales respaldadas por el pliego (`CDTI E.P.E.`, `MINISDEF/DIGEID`, `ET`, `UME`, `ERC`, operadores PMP y CPT, mantenedores de 1.er escalón, mandos superiores, contratista industrial y ciudadanía civil), sin clasificar subsistemas técnicos ni redes como *stakeholders*.

#### Scenario: Separación entre stakeholders y sistemas
- **WHEN** se consulta la tabla de partes interesadas de la ficha
- **THEN** todos sus registros son actores humanos u organizativos con su fuente en el pliego, mientras que el UAV de apoyo y las redes de comunicaciones figuran en la frontera del sistema y en el diagrama de contexto

### Requirement: Catálogo codificado de Necesidades de los Stakeholders (SN-*)
La ficha SHALL definir un catálogo codificado y no solapado de Necesidades de los *Stakeholders* con prefijo `SN-` (`SN-OPS-01` a `SN-PRO-01`), redactado en el dominio del problema y trazado a las cláusulas del `Anexo I` (`RGEN`, `RLT1`, `ROPE`, `RPdO`, `RNAV`, `RCOM`, `RSW`), listo para servir de origen de derivación en `Modelos/00_problema.sysml` y Fase 3.

#### Scenario: Cobertura y trazabilidad de necesidades
- **WHEN** se audita el catálogo `SN-*` de `entregables/Fase1/analisis_necesidad_UGV.md`
- **THEN** cada necesidad tiene un identificador único `SN-<DOMINIO>-NN`, está vinculada a sus *stakeholders* y cláusulas del pliego, y cubre las 7 familias de misiones del Lote 1 (`Anexo I` §6)

### Requirement: Medidas de Efectividad globales auditadas contra el pliego (MoEs)
La ficha SHALL incluir una tabla de Medidas de Efectividad globales (*MoEs*) cuyos umbrales (*Threshold*) y objetivos explícitos (*Objective*) concuerden literalmente con `docs/ROBOT_TERRESTRE_Contrato.pdf` y `docs/ROBOT_TERRESTRE_Anexo_I.pdf`, declarando expresamente como no especificados en el pliego los objetivos o métricas sin cifra contractual.

#### Scenario: Auditoría de rangos numéricos en MoEs
- **WHEN** se contrastan los MoEs de la ficha con el `Anexo I`
- **THEN** recogen fielmente tara `3.500–7.000 kg` (`RLT1-06`), carga útil `≥ 2.000 kg` (`RLT1-07`), masa misión `≤ 9.000 kg` (`RLT1-08`), potencia `≥ 140 kW` (`RLT1-09`), velocidades `≥ 75 / 50 km/h`, pendientes `≥ 60 % / 30 %`, obstáculo vertical `≥ 30 cm` umbral y `40 cm` objetivo (`RLT1-03`), vadeo `≥ 0,75 m` (`RLT1-10`), autonomías `≥ 8 h o 400 km` (`RGEN-14`) y `≥ 2 h o 100 km` (`RGEN-15`), remolque `≥ 3.000 kg` (`RGEN-10`/`RLT1-14`), remolcado `≥ 65 km/h` (`RGEN-16`), sin GNSS `≥ 5 km` (`RNAV-01`), BLOS `≥ 20 km` (`RCOM-02`), operación hasta `−30 °C` (§6) y `TRL 4 → TRL 7`, sin cifras inventadas

### Requirement: Coherencia factual del Diagrama de Contexto con el pliego
El diagrama de contexto (`entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md` y su imagen vectorial `.svg`) SHALL mantener coherencia exacta con el pliego oficial y con la ficha de necesidad, corrigiendo identificadores, combustible, rango de cargas de pago, condiciones ambientales y aclarando la frontera entre Plataforma UGV y Sistema UGV completo.

#### Scenario: Verificación de etiquetas y tabla de flujos del contexto
- **WHEN** se revisan `diagrama-contexto-mejorado.md` y `diagrama-contexto-mejorado.svg`
- **THEN** utilizan `RNAV-01` (no `RNAP-01`), biocombustible 100 % (`RGEN-11`, no diésel), `CP-01..14` y `PI-1..4` (`RLT1-12..14`, no `CP-01..13`), condición ambiental `RGEN-06` hasta `−30 °C` (no `-20 °C a +50 °C`) y explicitan que la vista representa la Plataforma UGV en interacción con sus subsistemas asociados y entorno
