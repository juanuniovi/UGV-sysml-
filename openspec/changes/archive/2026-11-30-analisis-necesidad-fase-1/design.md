# Design

## Context

Ver `proposal.md` (sección *Why*) para el diagnóstico de partida. Este cambio consolida el primer entregable del Issue `#23`: la ficha de Análisis de la Necesidad de la Fase 1 y la depuración factual de su Diagrama de Contexto asociado en `entregables/Fase1/`, estableciendo los identificadores `SN-*` y los MoEs globales auditados contra el pliego oficial que después se formalizarán en `Modelos/00_problema.sysml` y enlazarán con la Fase 3.

## Goals / Non-Goals

**Goals:**
- Fijar una única ficha oficial en `entregables/Fase1/analisis_necesidad_UGV.md`, evitando duplicidades con `docs/`.
- Combinar la claridad expositiva de la ficha previa (`Doc.01`, expediente `CPP 01/2026 AB`) con el rigor contractual del pliego auditado (`Contrato` §1 y `Anexo I` §1, §3 y §6).
- Establecer un catálogo de 11 necesidades `SN-*` limpio, completo y no solapado que permita derivar en Fase 3 cada requisito `SR-*` desde exactamente un `SN-*`.
- Corregir en `diagrama-contexto-mejorado.md` y `diagrama-contexto-mejorado.svg` los cuatro desajustes factuales detectados frente al pliego y explicitar la frontera Plataforma UGV vs. Sistema UGV completo.

**Non-Goals:**
- No se crea todavía `Modelos/00_problema.sysml` ni se modifican archivos de `Modelos/*.sysml` (quedan para la siguiente entrega del Issue `#23`).
- No se rediseña la geometría ni la estética del archivo `diagrama-contexto-mejorado.svg`; únicamente se corrigen sus etiquetas textuales desfasadas para mantener paridad exacta con `diagrama-contexto-mejorado.md`.

## Decisions

### 1. Ubicación canónica única en `entregables/Fase1/analisis_necesidad_UGV.md`
- **Decisión**: mantener la ficha en `entregables/Fase1/analisis_necesidad_UGV.md` y actualizar el enlace en `docs/plan_cierre_fases_1_2.md`.
- **Justificación**: respeta la organización por fases ya adoptada por el equipo (`entregables/Fase0/`, `entregables/Fase1/`), preserva la cercanía con `diagrama-contexto/` y evita mantener dos copias divergentes en `docs/` y `entregables/`.

### 2. Alcance explícito de cargas de pago (5 obligatorias + 3 opcionales representativas)
- **Decisión**: incluir en el alcance del Lote 1 las 5 cargas de pago obligatorias del pliego (`CP-01` hoja quitanieves, `CP-04` RWS, `CP-09` recarga 2 UAV, `CP-10` nodriza UGV, `CP-14` enganche remolque) más las 3 cargas opcionales ya modeladas en `Modelos/08_cargas_pago.sysml` (`CP-05` ISTAR, `CP-07` Logístico, `CP-08` MEDEVAC), dejando fuera de alcance el resto de opcionales (`CP-02`, `CP-03`, `CP-06`, `CP-11`, `CP-12`, `CP-13`).
- **Justificación**: resuelve la contradicción entre la ficha anterior y `08_cargas_pago.sysml`, cumple íntegramente con el mínimo contractual obligatorio del Lote 1 y da cobertura a los escenarios de misión clave de `Anexo I` §6 sin sobredimensionar el modelado.

### 3. Taxonomía de 11 Necesidades de los Stakeholders (`SN-*`)
- **Decisión**: estructurar el catálogo en 11 códigos (`SN-OPS-01`, `SN-MOD-01`, `SN-MOV-01`, `SN-ENE-01`, `SN-AUT-01`, `SN-NAV-01`, `SN-COM-01`, `SN-CON-01`, `SN-UXV-01`, `SN-LOG-01`, `SN-PRO-01`), uno por gran capacidad operativa del pliego.
- **Justificación**: garantiza que todos los subsistemas (`01`–`08`, `09`, `10`) y las 7 familias de misiones del Lote 1 queden cubiertos sin solapamientos, facilitando que en Fase 3 cada `SR-*` derive de exactamente un `SN-*`.

### 4. Política anti-alucinación en MoEs (*Threshold* vs. *Objective*)
- **Decisión**: reflejar exclusivamente los umbrales y objetivos respaldados literalmente por `Contrato` y `Anexo I` (incluyendo la disyunción `o` de `RGEN-14`/`RGEN-15`, el objetivo `40 cm` de `RLT1-03.e`, y los requisitos `[OPCIONAL]` como objetivos de mejora), marcando explícitamente como *«No especificado en el pliego»* las métricas sin cifra contractual (disponibilidad, MTBF, tiempo de cambio de carga, latencia, despliegue PMP).
- **Justificación**: cumple estrictamente la regla de auditoría anti-arrastre de `AGENTS.md`.

### 5. Estrategia de validación y compatibilidad
- No se toca `Modelos/*.sysml`, por lo que la integridad de Spec42 y los requisitos vigentes permanecen intactos.
- Validación mediante `openspec validate analisis-necesidad-fase-1 --strict`, comprobación automatizada de ausencia de cadenas erróneas (`RNAP-01`, `diésel`, `CP-01..13`, `-20 a +50`, `IS-Antigravity`, `metodologia-mbse`) y verificación XML bien formada del SVG.

## Risks / Trade-offs

- **[Cambios futuros al crear `Modelos/00_problema.sysml`]** → Mitigación: los identificadores `SN-*` y `MoE-*` se diseñan ya con formato válido para trasladarse 1:1 a SysML v2 (`SN_OPS_01`, `MOE_01`, etc.).
- **[Divergencia entre Mermaid y SVG en el diagrama de contexto]** → Mitigación: actualizar ambos archivos (`diagrama-contexto-mejorado.md` y `.svg`) en el mismo bloque y verificar coherencia de etiquetas.
