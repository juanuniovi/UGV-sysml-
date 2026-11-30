# Tasks

## 1. Consolidación de la ficha de Análisis de la Necesidad (`entregables/Fase1/analisis_necesidad_UGV.md`)

- [x] 1.1 Actualizar `entregables/Fase1/analisis_necesidad_UGV.md` con metadatos oficiales del equipo (5 integrantes), alcance y frontera explícita del SoI Lote 1 (incluyendo las 5 cargas obligatorias `CP-01`, `CP-04`, `CP-09`, `CP-10`, `CP-14` y las 3 opcionales representativas `CP-05`, `CP-07`, `CP-08`), sección de necesidad y problema alineada con `Contrato` §1 y `Anexo I` §1.1–1.2, tabla de *stakeholders* depurada (solo personas/organizaciones reales), catálogo de 11 necesidades `SN-*`, tabla de MoEs globales auditados contra el pliego, resumen de las 7 misiones del Lote 1 (`Anexo I` §6) y enlace corregido al diagrama de contexto; verificar que no quedan referencias rotas (`metodologia-mbse`, `IS-Antigravity`) ni cifras sin respaldo en el pliego.

## 2. Corrección factual del Diagrama de Contexto (`entregables/Fase1/diagrama-contexto/`)

- [x] 2.1 Actualizar `entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md` corrigiendo `RNAP-01` → `RNAV-01`, diésel → biocombustible 100 % (`RGEN-11`), `CP-01..13` / `PI-1..3` → `CP-01..14` / `PI-1..4` (`RLT1-12..14`), `-20 °C a +50 °C` → `RGEN-06` (hasta `−30 °C` en §6), y añadiendo una nota explícita sobre la frontera Plataforma UGV vs. Sistema UGV completo; verificar la ausencia de los textos erróneos en el archivo.
- [x] 2.2 Sincronizar las etiquetas textuales equivalentes en `entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.svg` (`RNAV-01`, biocombustible 100 %, `CP-01..14` / `PI-1..4`, `RGEN-06` hasta `−30 °C`) y validar que el SVG es XML bien formado mediante `python3 -c "import xml.etree.ElementTree as ET; ET.parse('entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.svg')"`.

## 3. Enlace único en la hoja de ruta (`docs/plan_cierre_fases_1_2.md`)

- [x] 3.1 Actualizar en `docs/plan_cierre_fases_1_2.md` la referencia del entregable `#23` de `docs/analisis_necesidad_UGV.md` a `entregables/Fase1/analisis_necesidad_UGV.md` y comprobar que el enlace relativo apunta al archivo existente.

## 4. Validación y trazabilidad final

- [x] 4.1 Ejecutar `openspec validate analisis-necesidad-fase-1 --strict` y verificar 0 errores y 0 avisos en los artefactos de OpenSpec.
- [x] 4.2 Verificar coherencia cruzada de identificadores (`SN-*`, `RGEN`, `RLT1`, `ROPE`, `RPdO`, `RNAV`, `RCOM`, `RSW`) y confirmar mediante `git status --short --branch` que no se ha modificado ningún archivo de `Modelos/*.sysml` (sin impacto en Spec42).

## Workflow follow-up

- Archivar el cambio con `opsx-archive` una vez completadas y verificadas todas las tareas, consolidando `openspec/specs/analisis-necesidad-fase-1/spec.md`.
- Continuar el Issue `#23` en la siguiente iteración con la creación de `Modelos/00_problema.sysml` (reflejando 1:1 estos `SN-*` y MoEs) y el saneamiento consensuado de los archivos compartidos.
