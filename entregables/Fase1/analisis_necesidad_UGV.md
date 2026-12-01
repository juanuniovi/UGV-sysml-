# Análisis de la Necesidad — Sistema UGV (Lote 1: Ruedas)

**Proyecto:** UGV Terrestre Pesado Multipropósito Dual (Expediente `CPP 01/2026 AB`)  
**Equipo operativo (5 integrantes):** Juan (`@juanuniovi`), José Escobedo (`@josescobedov`), César Bobes (`@cesarbobes`), Eloy Suárez Costales (`@EloySuarezCostales`) y Pelayo Pache Rodríguez (`@PelayoPacheRodriguez`)  
**Fase:** Fase 1 — Descripción del Problema (*Black Box* / Análisis Operacional) · **Issue:** `#23`  
**Fuentes primarias auditadas:** `docs/ROBOT_TERRESTRE_Contrato.pdf` (Cuadro de Características §1, §V.4) y `docs/ROBOT_TERRESTRE_Anexo_I.pdf` (§1, §2, §3.1–§3.9 y §6)

---

## 1. Alcance y Frontera del Sistema (SoI)

Este documento consolida el **Análisis de la Necesidad y de las Partes Interesadas (`Doc.01`)** a partir del pliego oficial de contratación precomercial (`CPP 01/2026 AB`): qué necesidad motiva el encargo, qué problema resuelve el sistema, dónde se sitúa su frontera, quiénes son sus *stakeholders*, qué necesidades de alto nivel (`SN-*`) deben satisfacerse y con qué **Medidas de Efectividad (`MoE-*`)** se evaluará el éxito. Sirve como línea base común para el paquete `Modelos/00_problema.sysml`, el CONOPS (Fase 2) y la trazabilidad `dependency` de los requisitos del sistema `SR-*` (Fase 3).

### 1.1. Dentro del Sistema de Interés (SoI — Lote 1: UGV de Ruedas)

Conforme a `Anexo I` §1.3 y §3.2.2, el **Sistema UGV** bajo alcance comprende:

- **Vehículo terrestre autónomo pesado de ruedas** (tracción 4×4, 6×6 u 8×8, arquitectura modular sobre barcaza común, propulsión híbrida y puntos de interfaz `PI-1` a `PI-4`).
- **UAV de Apoyo orgánico**, para facilitar la teleoperación, el seguimiento de misión, la consciencia situacional aérea y la extensión del enlace de comunicaciones.
- **Puesto de Mando Portable (PMP)**: puesto de operación (conducción, misión y carga útil) para el UGV y los UxV asociados, subsistemas auxiliares de comunicaciones y alimentación eléctrica, pérgola, mesas y sillas.
- **Dispositivo de Telemando Portable (CPT)**: terminal portátil para teleoperación cercana independiente (LOS) o lejana a través de las comunicaciones del PMP.
- **Subsistemas auxiliares**: baúles/maletas rugerizadas de transporte, transportines y accesorios de estiba/recuperación.
- **Cargas de pago en alcance del modelo (Lote 1)**:
  - **5 cargas obligatorias del pliego (`RLT1-12..14`):**
    1. `CP-01` — Hoja quitanieves (`PI-1`, zona frontal).
    2. `CP-04` — Estación de armas remota nacional, RWS (`PI-2`, zona superior).
    3. `CP-09` — Plataforma de recarga simultánea de 2 UAV: UAV de Apoyo + 1 UAV adicional externo (`PI-3`, bahía superior).
    4. `CP-10` — Subsistema de ≥ 2 puntos de recarga inalámbrica y acceso autónomo para UGV transportables externos — función Nodriza (`PI-3`, bahía superior).
    5. `CP-14` — Sistema de enganche trasero STANAG 4101 para arrastre de remolques de hasta 3.000 kg (`PI-4`, zona trasera).
  - **3 cargas opcionales representativas ya modeladas en `Modelos/08_cargas_pago.sysml` (`RLT1-13`, `Anexo I` §6):**
    1. `CP-05` — Módulo optrónico sobre mástil retráctil (`ISTAR`, `PI-2`).
    2. `CP-07` — Transporte logístico de equipos, materiales y víveres (`Logístico`, `PI-3`).
    3. `CP-08` — Evacuación sanitaria con camillas / célula medicalizada (`MEDEVAC`, `PI-3`).

### 1.2. Fuera del SoI (Sistemas Externos y Entorno Operacional)

Elementos con los que el Sistema UGV interactúa a través de sus fronteras, pero cuyo diseño no forma parte del sistema a desarrollar:

- **Actores humanos**: operadores de PMP y CPT, dotaciones y tropas acompañadas, personal de mantenimiento de 1.er escalón, personal de logística/estiba, mandos superiores y personal evacuado o ciudadanía civil.
- **Sistemas externos**: puestos de mando de unidades superiores (`ROPE-07.c`), ordenador externo de recepción de vídeo RTSP multicast (`RSW-08`), UAV adicional y UGV ligeros transportables externos al proyecto (`CP-09`, `CP-10`), vehículos tripulados acompañados o remolcadores (`RGEN-16`), aeronaves de ala fija STANAG 3400 y transporte terrestre UNE-EN 12195 (`RGEN-24/25`), infraestructuras externas de comunicaciones (red 5G, radio militar en dotación, constelaciones SATCOM y GNSS; `RCOM-01`, `RNAV-01`), puntos externos de recarga eléctrica (`RGEN-18`, opcional) y consumidores externos de potencia (`RGEN-19`, opcional).
- **Entorno físico y operacional**: terreno (carretera, *off-road* consolidado y poco consolidado, pendientes, obstáculos verticales y cauces de agua dulce/salada), climatología extrema (hasta `−30 °C` en tormentas invernales, lluvia, humedad, polvo, humo, niebla, corrosión y radiación solar; `RGEN-06`, §6), obstáculos estáticos/dinámicos, perturbaciones electromagnéticas/inhibición GNSS y amenazas hostiles o falsos señuelos (`RGEN-17`, `RCOM-03`).

### 1.3. Exclusiones explícitas del proyecto académico

- **Lote 2 (UGV de tracción a cadenas para trabajos sobre terreno):** fuera de alcance; el equipo modela exclusivamente el **Lote 1 (tracción a ruedas)**.
- **Resto de cargas de pago opcionales no modeladas:** `CP-02` (fresadora), `CP-03` (rodillo antiminas), `CP-06` (brazo robótico NRBQ), `CP-11` (contenedor manguera explosiva), `CP-12` (tolva dispensadora de sal) y `CP-13` (contenedores de muestras NRBQ).
- **Ejecución industrial y contractual física:** fabricación real de prototipos, ejecución presencial de pruebas de verificación y validación pre-operacional en Castilla-La Mancha (`Anexo I` §6), cursos presenciales a dotaciones, garantía de primer escalón, propiedad industrial/DPI y cláusulas puramente administrativas del contrato (`Anexos II a XVIII`).

---

## 2. Necesidad y Problema

**¿Qué necesidad u oportunidad motiva el encargo?**  
En el marco de la **Estrategia de Tecnología e Innovación para la Defensa (ETID)** y mediante un contrato de **Compra Pública Precomercial (CDTI E.P.E. en colaboración con el Ministerio de Defensa, cofinanciado con fondos FEDER)**, se requiere disponer de sistemas terrestres no tripulados (UGV) pesados capaces de ejecutar misiones de seguridad, defensa y emergencias civiles de alto riesgo (NRBQ, apertura de rutas, reconocimiento, transporte logístico, evacuación sanitaria, mantenimiento de paz y respuesta ante catástrofes o tormentas invernales) **eliminando la exposición de vidas humanas**. Actualmente las plataformas pesadas de este tipo siguen en fase experimental y no existen soluciones comerciales en niveles altos de madurez tecnológica; por ello se exige un salto tecnológico de **TRL 4 a TRL 7** (`Contrato` §1; `Anexo I` §1.1–1.2).

**¿Qué problema concreto debe resolver el Sistema UGV?**  
Concebir y diseñar un **Sistema UGV pesado multipropósito de uso dual (civil-militar)**, modular y de arquitectura abierta, desarrollado **nativamente como vehículo no tripulado** (`RGEN-04`, evitando el volumen, blindaje y sobrecoste de robotizar vehículos tripulados). Para el **Lote 1 (ruedas)**, la plataforma debe transportar grandes cargas útiles (≥ 2.000 kg) y reconfigurarse con facilidad mediante puntos de interfaz estandarizados, manteniendo elevadas prestaciones de movilidad en carretera y *off-road* para acompañar sin retraso a vehículos tripulados, con operación supervisada (teleoperada y autónoma), resiliencia ante entornos con GNSS denegado o comunicaciones degradadas y capacidad de operar con baja firma térmica, acústica y electromagnética (`Anexo I` §1.2, §3.1–§3.8).

**¿Por qué se limita el problema al Lote 1?**  
El propio pliego reconoce la imposibilidad de cubrir todos los terrenos y tipos de misión con una única cadena cinemática eficiente, dividiendo el desarrollo en dos lotes independientes (`Anexo I` §1.3, `RGEN-27`). Nuestro equipo aborda exclusivamente el **Lote 1 (ruedas para operaciones de alta movilidad: operaciones tácticas, transporte, apoyo y limpieza de rutas)**.

---

## 3. Identificación de las Partes Interesadas (*Stakeholders*)

> *Nota metodológica:* en esta tabla figuran únicamente **actores humanos y organizaciones reales** respaldados por el pliego. Los elementos técnicos que antes aparecían mezclados (`UAV de apoyo`, `Redes de comunicaciones`) se han reubicado correctamente en la frontera del sistema (§1.1 y §1.2) y en el Diagrama de Contexto.

| ID | Stakeholder | Rol e interés principal en el sistema | Fuente en el pliego |
| :--- | :--- | :--- | :--- |
| `STK-01` | **CDTI E.P.E.** | Órgano de contratación y financiador de I+D (FEDER). Exige cumplimiento de hitos, salto `TRL 4 → TRL 7`, arquitectura abierta/modular y viabilidad de explotación futura. | `Contrato` §1, §3, §V; `Anexo I` §1 |
| `STK-02` | **Ministerio de Defensa (MINISDEF / DIGEID)** | Entidad usuaria firmante del convenio de colaboración (6/10/2025). Define las necesidades operativas y valida el sistema en entorno pre-operacional. | `Contrato` §1; `Anexo I` §1.4, §3.10 |
| `STK-03` | **Fuerzas Armadas: Ejército de Tierra (ET) y UME** | Unidades usuarias finales en misiones militares (ISTAR, NRBQ, logística, MEDEVAC, mantenimiento de paz, nodriza) y de emergencias civiles (tormentas invernales, SAR, catástrofes). | `Anexo I` §1.1, §1.4, §3.5 (`ROPE-09`), §6 |
| `STK-04` | **Equipo Responsable del Contrato (ERC) y Grupo Técnico** | Supervisa técnicamente la ejecución, evalúa la arquitectura/documentación (`UML`/`SysML`) y verifica la superación de los criterios de pruebas. | `Contrato` §V.4, §VI.1; `Anexo I` §1.4, §3.9–3.11 |
| `STK-05` | **Operador de PMP (Conducción y Misión)** | Planifica misiones *offline*, teleopera el UGV y supervisa su navegación autónoma y la del UAV de apoyo desde el Puesto de Mando Portable sin sobrecarga cognitiva. | `Anexo I` §1.5, §3.4–§3.6 (`RPdO-04`, `RPdO-06`) |
| `STK-06` | **Operador de Carga Útil (en PMP)** | Opera el tercer interfaz independiente del PMP dedicado al control de sensores, efectores y cargas de pago instaladas en los puntos de interfaz. | `Anexo I` §3.6 (`RPdO-06`) |
| `STK-07` | **Operador de CPT (Teleoperación Cercana)** | Gobierna el UGV en línea de vista (o a través del PMP) mediante el dispositivo portátil tipo tablet con joysticks y conmuta modos de detección (`NORMAL`/`SIGILOSO`). | `Anexo I` §1.3, §1.5, §3.4 (`ROPE-03`), `RGEN-09` |
| `STK-08` | **Personal de Mantenimiento de 1.er Escalón y Logística** | Realiza limpieza post-misión, repostaje de biocombustible, recarga de baterías, diagnosis, estiba para transporte aéreo/terrestre y reparaciones sencillas con mínima variedad de herramientas. | `Anexo I` §1.3, `RGEN-07/08`, `RGEN-24/25`, `ROPE-07.c` |
| `STK-09` | **Mandos y Unidades Superiores** | Reciben los productos de misión (imágenes, vídeo STANAG 4609, telemetría y alertas) al finalizar o durante la operación y coordinan operaciones conjuntas con vehículos tripulados. | `Anexo I` §1.2, `ROPE-07.c`, `RSW-07/08` |
| `STK-10` | **Contratista / Integrador Industrial** | Diseña, fabrica e integra el sistema buscando sencillez y economía de fabricación/reparación (`RGEN-07`), cumplimiento normativo (STANAG, UNE-EN, marcado CE, DNSH) y escalabilidad comercial. | `Contrato` §I.4, §V.1; `Anexo I` `RGEN-07` |
| `STK-11` | **Ciudadanía civil y personal evacuado** | Beneficiarios indirectos en operaciones duales de rescate (`SAR`), evacuación sanitaria segura (`MEDEVAC`), despeje de viales en tormentas invernales y mantenimiento de paz. | `Anexo I` §1.1–1.2, §6 |

---

## 4. Catálogo de Necesidades de los *Stakeholders* (`SN-*`)

Cada necesidad representa una gran capacidad operativa del Dominio del Problema, sin solapamiento entre ellas, preparada para replicarse 1:1 en `Modelos/00_problema.sysml` y servir como origen único de derivación (`dependency`) para los requisitos del sistema `SR-*` en la Fase 3.

| ID Necesidad | Título | Descripción en el Dominio del Problema | Stakeholders | Trazabilidad en el Anexo I |
| :--- | :--- | :--- | :--- | :--- |
| **`SN-OPS-01`** | **Operación dual no tripulada sin exposición humana** | Ejecutar misiones militares y civiles de alto riesgo con una plataforma concebida nativamente como no tripulada, evitando exponer tripulación y alcanzando madurez pre-operacional (`TRL 7`). | `STK-01`, `STK-02`, `STK-03`, `STK-11` | `Contrato` §1; `RGEN-01`, `RGEN-04`, `RGEN-27`, `ROPE-09`, §6 |
| **`SN-MOD-01`** | **Modularidad, barcaza común e intercambiabilidad de cargas** | Reconfigurar con rapidez una misma barcaza base para múltiples misiones mediante puntos de interfaz estandarizados (`PI-1` a `PI-4`) que admitan cargas pesadas sin comprometer la estabilidad. | `STK-02`, `STK-03`, `STK-06`, `STK-10` | `RGEN-02`, `RGEN-03`, `RGEN-05`, `RGEN-28`, `RGEN-29`, `RLT1-12..14` |
| **`SN-MOV-01`** | **Alta movilidad todoterreno y acompañamiento a unidades** | Desplazarse ágilmente sobre ruedas por carretera y terreno *off-road* (pendientes, obstáculos verticales, vadeo y firme degradado) al ritmo de vehículos tripulados y dentro de los límites de masa del lote. | `STK-03`, `STK-05`, `STK-09` | `RLT1-01..08`, `RLT1-10`, §1.2 |
| **`SN-ENE-01`** | **Propulsión híbrida sostenible, autonomía y sigilo acústico-térmico** | Disponer de propulsión híbrida compatible con biocombustible 100 % y autonomía prolongada, junto con un modo puramente eléctrico silencioso de baja firma térmica y recarga interna (con opción enchufable y de exportación de energía). | `STK-02`, `STK-03`, `STK-08` | `RGEN-11..15`, `RGEN-18` (opc.), `RGEN-19` (opc.), `RLT1-09` |
| **`SN-AUT-01`** | **Modos de operación, autonomía supervisada y evasión segura** | Operar de forma fluida en modos *Fuera de línea*, *Teleoperado* y *Autónomo* (waypoints, destino, vuelta a casa, *Follow-Me* y lanzadera), detectando y evadiendo obstáculos tanto en modo `NORMAL` como `SIGILOSO`, con frenado automático progresivo inhabilitable manualmente. | `STK-03`, `STK-05`, `STK-07` | `RGEN-09`, `RGEN-17`, `ROPE-01..03`, `ROPE-05..10` |
| **`SN-NAV-01`** | **Navegación resiliente en entornos con GNSS denegado** | Determinar la posición y proseguir la navegación autónoma con seguridad en entornos electromagnéticos degradados o sin cobertura satelital mediante tecnologías independientes del GNSS. | `STK-03`, `STK-05` | `RNAV-01` |
| **`SN-COM-01`** | **Comunicaciones robustas LOS/BLOS y recuperación ante fallo** | Mantener el control, la teleoperación y la telemetría a corta y larga distancia (`BLOS ≥ 20 km`) con alternativas civiles/militares (5G, radio táctica TRANSEC/COMSEC, satélite), detección de degradación y auto-recuperación del enlace (más opción de fibra). | `STK-03`, `STK-05`, `STK-07`, `STK-09` | `RCOM-01..04`, `RCOM-05` (opc.) |
| **`SN-CON-01`** | **Puesto de mando portable y consciencia situacional 360°** | Planificar, supervisar y controlar el UGV, la misión y las cargas desde estaciones portables (PMP y CPT) con visión perimetral 360° diurna/nocturna/térmica, iluminación 360° protegida, vídeo normalizado y baja carga cognitiva. | `STK-04`, `STK-05`, `STK-06`, `STK-07`, `STK-09` | `RGEN-20..22`, `RPdO-01..08`, `RSW-01..08` |
| **`SN-UXV-01`** | **Apoyo aéreo orgánico y capacidad nodriza de UxV** | Incorporar un UAV de apoyo (modos *Teleoperado* y *Cautivo Virtual*) para ampliar la consciencia situacional y el alcance, así como embarcar y recargar UAV/UGV ligeros con acceso autónomo. | `STK-03`, `STK-05`, `STK-09` | `RGEN-05`, `ROPE-04`, `RLT1-13` (`CP-09`, `CP-10`), §1.3, §6 |
| **`SN-LOG-01`** | **Despliegue estratégico, arrastre, recuperación y mantenibilidad** | Garantizar transporte aéreo y terrestre seguro, arrastre de remolques, remolcado pasivo por otros vehículos, auto-recuperación en terreno difícil y mantenimiento de 1.er escalón simple y económico. | `STK-08`, `STK-10` | `RGEN-07`, `RGEN-08` (opc.), `RGEN-10`, `RGEN-16`, `RGEN-23..26`, `RLT1-14`, `ROPE-07.c` |
| **`SN-PRO-01`** | **Supervivencia ambiental y protección en escenarios hostiles** | Operar con fiabilidad bajo agentes ambientales extremos (temperatura hasta `−30 °C`, lluvia, humedad, corrosión, radiación solar, impactos en faros) y admitir protección modular balística/antiexplosivos y autodefensa (`RWS`). | `STK-02`, `STK-03`, `STK-11` | `RGEN-06`, `RGEN-21`, `RLT1-11` (opc.), `RLT1-13` (`CP-04`), §6 |

---

## 5. Medidas de Efectividad Globales (*MoEs — Measures of Effectiveness*)

Todos los umbrales (*Threshold*) y objetivos (*Objective*) recogidos a continuación han sido auditados directamente contra `ROBOT_TERRESTRE_Contrato.pdf` y `ROBOT_TERRESTRE_Anexo_I.pdf`.

### 5.1. MoEs cuantitativos fijados en el pliego oficial (Lote 1)

| ID MoE | Medida de Efectividad | Umbral (*Threshold* — obligatorio) | Objetivo (*Objective* — deseable / opcional del pliego) | Fuente exacta | Necesidad |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `MOE-01` | Masa en vacío (tara) de la plataforma | `3.500 kg ≤ tara ≤ 7.000 kg` | No especificado en el pliego | `RLT1-06` | `SN-MOV-01` |
| `MOE-02` | Capacidad de carga útil mínima | `≥ 2.000 kg` | No especificado en el pliego | `RLT1-07` | `SN-MOD-01` |
| `MOE-03` | Masa máxima en orden de misión | `≤ 9.000 kg` (en ningún caso superior) | No especificado en el pliego | `RLT1-08` | `SN-MOV-01` |
| `MOE-04` | Potencia total de propulsión | `≥ 140 kW` (`190 CV`) | No especificado en el pliego | `RLT1-09` | `SN-ENE-01` |
| `MOE-05` | Velocidad máxima en carretera | `≥ 75 km/h` | No especificado en el pliego | `RLT1-03.a` | `SN-MOV-01` |
| `MOE-06` | Velocidad máxima campo a través | `≥ 50 km/h` | No especificado en el pliego | `RLT1-03.b` | `SN-MOV-01` |
| `MOE-07` | Pendiente máxima superable (frontal / lateral) | Frontal `≥ 60 %` · Lateral `≥ 30 %` | No especificado en el pliego | `RLT1-03.c/d` | `SN-MOV-01` |
| `MOE-08` | Superación de obstáculos verticales | `≥ 30 cm` | **`40 cm`** *(«siendo deseable cuarenta (40) cm»)* | `RLT1-03.e` | `SN-MOV-01` |
| `MOE-09` | Profundidad de vadeo sin preparación | `≥ 0,75 m` (agua dulce y salada) | No especificado en el pliego | `RLT1-10` | `SN-MOV-01` |
| `MOE-10` | Autonomía total de operación | `≥ 8 h` **o** `≥ 400 km` | No especificado en el pliego | `RGEN-14` | `SN-ENE-01` |
| `MOE-11` | Autonomía en modo puramente eléctrico | `≥ 2 h` **o** `≥ 100 km` | No especificado en el pliego | `RGEN-15` | `SN-ENE-01` |
| `MOE-12` | Capacidad de arrastre de remolque trasero | `≥ 3.000 kg` (STANAG 4101) | Gancho escamoteable *(deseable)* | `RGEN-10`, `RLT1-14` | `SN-LOG-01` |
| `MOE-13` | Velocidad de remolcado pasivo | `≥ 65 km/h` | No especificado en el pliego | `RGEN-16` | `SN-LOG-01` |
| `MOE-14` | Distancia de navegación autónoma sin GNSS | `≥ 5 km` (≥ 3 tecnologías independientes) | Máxima duración hasta recuperar señal | `RNAV-01` | `SN-NAV-01` |
| `MOE-15` | Alcance de comunicaciones BLOS | `≥ 20 km` | Fibra óptica carrete `≥ 100 m` `[OPCIONAL]` | `RCOM-02`, `RCOM-05` | `SN-COM-01` |
| `MOE-16` | Temperatura extrema en tormentas invernales | Operación hasta `−30 °C` (resistencia ambiental `RGEN-06`) | No especificado en el pliego | `RGEN-06`, `Anexo I` §6 | `SN-PRO-01` |
| `MOE-17` | Exportación externa y recarga enchufable | No obligatorias | `[OPCIONAL]` Exportación `≥ 120 kW` (`RGEN-19`) y movilidad híbrida enchufable (`RGEN-18`) | `RGEN-18`, `RGEN-19` | `SN-ENE-01` |
| `MOE-18` | Nivel de madurez tecnológica alcanzado | `TRL 7` (partiendo de mínimo `TRL 4`) | Comercialización y marcado CE | `Contrato` §1, §V.1 | `SN-OPS-01` |

### 5.2. Métricas operativas sin cifra contractual en el pliego

Para evitar introducir valores no auditados, se deja constancia expresa de que el pliego **no fija cifras numéricas** para: tasa de disponibilidad operativa (`%`), tiempo medio entre fallos (`MTBF`), tiempo máximo de intercambio de cargas de pago, tiempo máximo de despliegue del PMP ni latencia máxima de teleoperación o frenado (salvo la exigencia cualitativa de cambio rápido de modo sin retrasar la misión en `ROPE-10`). Si el equipo decide fijar márgenes internos en fases posteriores, se rotularán como *requisitos derivados de diseño interno*.

---

## 6. Escenarios de Misión del Lote 1 y Diagrama de Contexto

### 6.1. Familias de misiones del Lote 1 (`Anexo I` §3.5 `ROPE-09` y §6)

Constituyen la base de los **Casos de Uso** que se formalizarán en `Modelos/00_problema.sysml` y en el CONOPS (Fase 2):

1. **Defensa frente a riesgos NRBQ:** barrido planificado en área contaminada, alertas al PMP y toma/transporte de muestras segregadas *(carga `CP-06/CP-13` opcional fuera de nuestro alcance de modelado detallado)*.
2. **ISTAR (Inteligencia, Vigilancia, Adquisición de Objetivos y Reconocimiento):** patrulla y observación prolongada con módulo EO/IR (`CP-05`), coordinación con el UAV orgánico, navegación por waypoints y operación en modo sigiloso.
3. **SAR / MEDEVAC (Búsqueda, Rescate y Evacuación Médica):** traslado seguro de heridos (`CP-08`), operación en modo lanzadera, retorno automático ante degradación de enlace y navegación sin GNSS.
4. **Operaciones en tormentas invernales severas:** apertura y mantenimiento de viales bajo nieve/hielo con hoja quitanieves obligatoria (`CP-01`) hasta `−30 °C`.
5. **Transporte logístico:** movimiento de materiales y víveres (`CP-07`) y arrastre de remolques (`CP-14`) en convoy (*Follow-Me*) o en solitario.
6. **Sistema Nodriza (UGV/UAV acompañados):** transporte y recarga simultánea de 2 UAV (`CP-09`) y recarga inalámbrica + acceso autónomo de UGV ligeros (`CP-10`), actuando como nodo relé BLOS.
7. **Mantenimiento de paz:** patrulla disuasoria, consciencia situacional 360° y autoprotección mediante estación de armas remota obligatoria (`CP-04`, RWS) con opción de blindaje modular (`RLT1-11`).

### 6.2. Diagrama de contexto

El diagrama de contexto operacional (interacciones `[INFO]`, `[PWR]` y `[MAT]` entre la plataforma UGV, sus subsistemas asociados y los actores externos) se mantiene actualizado y alineado con esta ficha en [`diagrama-contexto/diagrama-contexto-mejorado.md`](diagrama-contexto/diagrama-contexto-mejorado.md) y su vista vectorial [`diagrama-contexto/diagrama-contexto-mejorado.svg`](diagrama-contexto/diagrama-contexto-mejorado.svg).

---

## 7. Entregables de la Fase 1

| Entregable | Formato | Ubicación |
| :--- | :--- | :--- |
| Ficha de Análisis de la Necesidad (alcance, frontera, *stakeholders*, `SN-*`, `MoE-*` y misiones) | Markdown | [`entregables/Fase1/analisis_necesidad_UGV.md`](analisis_necesidad_UGV.md) |
| Diagrama de Contexto Operacional (Mermaid + tabla de flujos + SVG) | Markdown / SVG | [`entregables/Fase1/diagrama-contexto/diagrama-contexto-mejorado.md`](diagrama-contexto/diagrama-contexto-mejorado.md) |
| Formalización en SysML v2 del Dominio del Problema (`package Problema`) | SysML v2 | [`Modelos/00_problema.sysml`](../../Modelos/00_problema.sysml) |
