# Proposal

## Why

El primer entregable del Issue `#23` consiste en consolidar el **Análisis de la Necesidad de la Fase 1** antes de pasar a la creación del paquete `Modelos/00_problema.sysml` y a la Fase 3. La versión previa ubicada en `entregables/Fase1/analisis_necesidad_UGV.md` y su diagrama asociado (`entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md` y `.svg`) aportan una buena base inicial, pero presentan carencias frente a la auditoría directa del pliego oficial (`docs/ROBOT_TERRESTRE_Contrato.pdf` y `docs/ROBOT_TERRESTRE_Anexo_I.pdf`) y frente a las exigencias de trazabilidad de Fases 1 y 3:

- Metadatos sin actualizar (`IS-Antigravity / Agente IS`), referencia rota a `docs/metodologia-mbse.md` y ausencia de frontera explícita del Sistema de Interés (SoI) frente a sistemas externos.
- Contradicción de alcance en cargas de pago (excluye todas las opcionales pese a que `Modelos/08_cargas_pago.sysml` modela `CP-05`, `CP-07` y `CP-08`, y no enumera las 5 cargas obligatorias del Lote 1).
- Tabla de *stakeholders* que mezcla actores humanos/organizativos con subsistemas o infraestructuras (`UAV de apoyo`, `Redes de Comunicaciones`) y omite entidades clave del pliego (`DIGEID`, `ET`, `UME`, `ERC`, mandos superiores, contratista industrial).
- Ausencia del **catálogo codificado de Necesidades (`SN-*`)**, de las **Medidas de Efectividad globales (*MoEs — Threshold & Objective*)** y de la síntesis de las **7 misiones del Lote 1 (`Anexo I` §6)** necesarias para anclar la Fase 3.
- Cuatro desajustes factuales en `diagrama-contexto-mejorado.md` y `.svg` (`RNAP-01` en vez de `RNAV-01`, *diésel* en vez de biocombustible 100 % `RGEN-11`, `CP-01..13` en vez de `CP-01..14` `RLT1-14`, y rango `-20 °C a +50 °C` no respaldado por el pliego frente a `hasta −30 °C` de §6).

## What Changes

1. **Consolidar `entregables/Fase1/analisis_necesidad_UGV.md` como ficha única oficial de Fase 1** (combinando la estructura clara de `Doc.01` previa con la auditoría literal del pliego):
   - Actualizar metadatos con los 5 integrantes operativos oficiales y eliminar referencias rotas.
   - Definir explícitamente la **Frontera del SoI (Lote 1 — Ruedas)** frente al entorno y sistemas externos, precisando el alcance de cargas de pago: las **5 obligatorias del pliego** (`CP-01`, `CP-04`, `CP-09`, `CP-10`, `CP-14`) más las **3 opcionales representativas ya modeladas** (`CP-05` ISTAR, `CP-07` Logístico, `CP-08` MEDEVAC), dejando fuera de alcance el resto de cargas opcionales, el Lote 2 (cadenas), la fabricación/ensayos físicos y las cláusulas puramente administrativas.
   - Conservar y afinar la sección de **Necesidad y Problema** incorporando el salto `TRL 4 → TRL 7` y el marco ETID/FEDER (`Contrato` §1, `Anexo I` §1.1–1.2).
   - Depurar la **Tabla de *Stakeholders*** dejando exclusivamente personas y organizaciones reales del pliego (CDTI, MINISDEF/DIGEID, ET y UME, ERC/Grupo Técnico, operadores de PMP conducción+misión y carga útil `RPdO-06`, operador CPT, mantenedores de 1.er escalón, mandos superiores `ROPE-07.c`, contratista industrial `RGEN-07` y ciudadanía civil).
   - Incorporar el **Catálogo de 11 Necesidades de los *Stakeholders* (`SN-OPS-01` a `SN-PRO-01`)** trazables a las cláusulas del `Anexo I` (`RGEN`, `RLT1`, `ROPE`, `RPdO`, `RNAV`, `RCOM`, `RSW`).
   - Incorporar la **Tabla de Medidas de Efectividad Globales (*MoEs — Threshold & Objective*)** 100 % auditadas contra el pliego oficial (sin inventar valores *Objective* ni métricas ausentes en el pliego).
   - Incorporar el resumen de los **7 escenarios de misión del Lote 1 (`Anexo I` §6)** como puente a los Casos de Uso y el enlace actualizado al diagrama de contexto.
2. **Corregir los desajustes del diagrama de contexto (`entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md` y `.svg`)**:
   - Corregir `RNAP-01` → `RNAV-01`, *diésel* → biocombustible 100 % (`RGEN-11`), `CP-01..13` / `PI-1..3` → `CP-01..14` / `PI-1..4` (`RLT1-12..14`) y `-20 °C a +50 °C` → `RGEN-06` / hasta `−30 °C` (§6).
   - Aclarar explícitamente que la vista de contexto muestra la **Plataforma UGV (Lote 1)** en el centro junto con los subsistemas asociados del SoI (PMP/CPT, UAV y Cargas de Pago) y los actores externos del entorno.
3. **Evitar duplicidad documental en `docs/plan_cierre_fases_1_2.md`**:
   - Actualizar la referencia del entregable `#23` de `docs/analisis_necesidad_UGV.md` a `entregables/Fase1/analisis_necesidad_UGV.md`.

## Capabilities

### New Capabilities
- `analisis-necesidad-fase-1`: especificación del entregable oficial de Análisis de la Necesidad y Contexto de la Fase 1 (frontera del SoI Lote 1, *stakeholders*, catálogo codificado de necesidades `SN-*`, MoEs globales auditados contra el pliego y coherencia del diagrama de contexto).

### Modified Capabilities
*(Ninguna)*

## Auditoría contra el pliego y protección de requisitos

- **Fuentes primarias auditadas (con autorización expresa de `@juanuniovi` el `2026-11-30`)**: `docs/ROBOT_TERRESTRE_Contrato.pdf` (Cuadro de Características §1, pág. 5; §V.4) y `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (§1.1–1.5, §2.1, §3.1 `RGEN-01..29`, §3.2 `RLT1-01..14`, §3.4–§3.9 `ROPE-01..10`, `RPdO-01..08`, `RNAV-01`, `RCOM-01..05`, `RSW-01..08`, y §6 págs. 140–141).
- **Requisitos del pliego contrastados**: todos los umbrales numéricos citados en los MoEs proceden literalmente del `Anexo I`: `RLT1-06` (tara `3.500–7.000 kg`), `RLT1-07` (carga útil `≥ 2.000 kg`), `RLT1-08` (masa misión `≤ 9.000 kg`), `RLT1-09` (potencia `≥ 140 kW`), `RLT1-03` (vel. carretera `≥ 75 km/h`, campo a través `≥ 50 km/h`, pendiente frontal `≥ 60 %`, lateral `≥ 30 %`, obstáculo vertical `≥ 30 cm` umbral / `40 cm` deseable), `RLT1-10` (vadeo `≥ 0,75 m`), `RGEN-14` (`≥ 8 h` o `400 km`), `RGEN-15` (`≥ 2 h` o `100 km`), `RGEN-10` y `RLT1-14` (`CP-14`, remolque `≥ 3.000 kg`), `RGEN-16` (remolcado `≥ 65 km/h`), `RNAV-01` (`≥ 5 km` sin GNSS), `RCOM-02` (BLOS `≥ 20 km`), `RGEN-19` (`[OPCIONAL]` `≥ 120 kW`), `RCOM-05` (`[OPCIONAL]` fibra `≥ 100 m`), §6 (`−30 °C` en tormentas invernales) y `Contrato` §1 (`TRL 4 → TRL 7`).
- **Sin conflictos ni modificaciones de requisitos vigentes**: no se modifica ningún archivo de `Modelos/*.sysml` ni ninguna especificación existente en `openspec/specs/`.

## Fuera de alcance

- La creación de `Modelos/00_problema.sysml` y las correcciones en archivos compartidos (`00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`) del Issue `#23` se abordarán en propuestas OpenSpec separadas tras consolidar esta ficha de Fase 1.
- No se modifican archivos de `Modelos/*.sysml` ni vistas en `Modelos/11_vistas.sysml`.

## Impact

- `entregables/Fase1/analisis_necesidad_UGV.md` (consolidación principal).
- `entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md` y `entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.svg` (corrección de los 4 desajustes factuales y aclaración de frontera).
- `docs/plan_cierre_fases_1_2.md` (actualización de la ruta de la ficha para evitar duplicidad).
- `openspec/specs/analisis-necesidad-fase-1/spec.md` (nueva especificación al archivar).
- Sin cambios en `Modelos/*.sysml`.
