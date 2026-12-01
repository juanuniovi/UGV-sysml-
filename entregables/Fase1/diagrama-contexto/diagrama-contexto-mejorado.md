# Diagrama de Contexto — Plataforma UGV (Lote 1 - Ruedas)

El siguiente diagrama SysML / MBSE representa la **Plataforma terrestre UGV (Lote 1 — Ruedas)** como **caja central** y sus interacciones con los subsistemas asociados del Sistema UGV (`Anexo I` §1.3: PMP/CPT, UAV de Apoyo y Cargas de Pago) y con los actores externos y el entorno operacional identificados en el pliego de contratación (`CPP 01/2026 AB`) y en la ficha [`analisis_necesidad_UGV.md`](../analisis_necesidad_UGV.md).

> **Aclaración de frontera (*Plataforma UGV* vs. *Sistema UGV completo*):** según `Anexo I` §1.3, el **Sistema UGV** contractual incluye la plataforma terrestre, el Puesto de Mando Portable (PMP), la Consola CPT, el UAV de Apoyo orgánico y las cargas de pago en alcance (`CP-01`, `CP-04`, `CP-09`, `CP-10`, `CP-14` obligatorias + `CP-05`, `CP-07`, `CP-08` opcionales modeladas). Este diagrama toma como foco central la **Plataforma UGV** para visualizar explícitamente tanto sus interfaces con los subsistemas asociados del SoI como con los actores externos del entorno.

---

## 1. Vista Gráfica del Diagrama de Contexto

![Diagrama de Contexto Operacional UGV](diagrama-contexto-mejorado.svg)

> *Nota:* Puedes abrir directamente el archivo vectorial [`diagrama-contexto-mejorado.svg`](diagrama-contexto-mejorado.svg) en tu navegador para verlo a pantalla completa, insertarlo en informes o exportarlo a PDF/PNG.

---

## 2. Definición en Mermaid (SysML / MBSE)

```mermaid
flowchart LR
    %% ========================================================
    %% ACTORES EXTERNOS
    %% ========================================================
    PuestoMando["Puesto de Mando (PMP / CPT)\ny Operadores"]
    Satelites["Constelaciones Satelitales\n(GNSS / SATCOM)"]
    UAV["UAV de Apoyo Orgánico\n(Modo Cautivo Virtual / Teleoperado)"]
    CargasPago["Cargas de Pago Modulares\n(CP-01..14: PI-1..PI-4)"]
    OtrosUxV["Otros UxV / UGV Ligeros\n(Modo Nodriza e Inducción)"]
    VehiculosTrip["Vehículos Tripulados y Tropas\n(Convoy / Follow-me / Evacuación)"]
    Obstaculos["Obstáculos del Entorno\n(Estáticos y Dinámicos)"]
    Terreno["Terreno y Firme de Rodadura\n(Pendientes ≥60%, Vadeo ≥0,75 m, hasta −30 °C)"]
    Mantenimiento["Personal de Mantenimiento\n(1er Escalón / Biocombustible 100%)"]

    %% ========================================================
    %% PLATAFORMA CENTRAL (CAJA NEGRA)
    %% ========================================================
    SistemaUGV(("PLATAFORMA UGV\n(Lote 1 - Ruedas)\n[Barcaza + Propulsión +\nAutonomía + Interfaces PI-1..4]"))

    %% ========================================================
    %% INTERACCIONES Y FLUJOS TIPIFICADOS
    %% ========================================================
    PuestoMando <-->|"[INFO] Comandos C2 / Telemetría y Vídeo"| SistemaUGV
    Satelites -->|"[INFO] Posicionamiento GNSS y Enlace BLOS"| SistemaUGV
    SistemaUGV -->|"[PWR] Recarga de baterías (CP-09)"| UAV
    UAV -->|"[INFO] Vídeo aéreo cenital y telemetría"| SistemaUGV
    SistemaUGV -->|"[PWR/INFO] Alimentación bus y Control (PI-1..4)"| CargasPago
    CargasPago -->|"[MAT] Masa y fijación mecánica"| SistemaUGV
    SistemaUGV -->|"[PWR] Recarga inalámbrica por inducción (CP-10)"| OtrosUxV
    OtrosUxV -->|"[MAT] Rampa de acceso y transporte"| SistemaUGV
    VehiculosTrip -.->|"[INFO] Detección baliza / silueta Follow-me"| SistemaUGV
    SistemaUGV -->|"[MAT] Evacuación heridos (CP-08) y pertrechos"| VehiculosTrip
    Obstaculos -.->|"[INFO] Ecos LiDAR/Radar y siluetas ópticas"| SistemaUGV
    SistemaUGV -->|"[MAT] Maniobra evasiva de trayectoria"| Obstaculos
    SistemaUGV <-->|"[MAT] Esfuerzo tractor, contacto y adherencia"| Terreno
    Mantenimiento <-->|"[MAT/PWR/INFO] Biocombustible 100%, recarga y diagnosis"| SistemaUGV
```

---

## 3. Resumen de Flujos e Interfaces de Contexto

| Elemento / Actor | Tipo de Flujo | Dirección | Descripción Técnica | Requisito Trazable |
|---|---|---|---|---|
| **Puesto de Mando (PMP / CPT) y Operadores** *(subsistema SoI + actores)* | `[INFO]` | Bidireccional | Comandos C2, waypoints, selección de modos operativos y de detección (`NORMAL`/`SIGILOSO`), telemetría y streaming de vídeo de conducción. | `RGEN-01`, `RGEN-09`, `ROPE-01..03`, `RPdO-01..06` |
| **Constelaciones Satelitales** *(externo)* | `[INFO]` | Bidireccional | Posicionamiento GNSS global (con respaldo alternativo ≥ 5 km en GNSS denegado) y enlace de datos satelital BLOS (≥ 20 km). | `RNAV-01`, `RCOM-01.c`, `RCOM-02` |
| **UAV de Apoyo Orgánico** *(subsistema SoI)* | `[PWR]` / `[INFO]` | Bidireccional | Recarga de baterías en bahía (`CP-09`), control de modo *Cautivo Virtual* / *Teleoperado* y recepción de vídeo cenital y relé. | `ROPE-04`, `RLT1-13` (`CP-09`) |
| **Cargas de Pago Modulares** *(subsistema SoI)* | `[PWR]` / `[INFO]` / `[MAT]` | Bidireccional | Suministro de potencia, bus de control y fijación mecánica en Puntos de Interfaz `PI-1` a `PI-4` (`CP-01..14`, alcance: obligatorias `CP-01/04/09/10/14` + opcionales `CP-05/07/08`). | `RGEN-02`, `RGEN-28`, `RGEN-29`, `RLT1-12..14` |
| **Otros UxV (UGV ligeros / UAV adicional)** *(externo)* | `[PWR]` / `[MAT]` | Bidireccional | Rampa de embarque con acceso autónomo para transporte nodriza y recarga inalámbrica por inducción (≥ 2 puntos, `CP-10`) + segundo UAV (`CP-09`). | `RGEN-05`, `RLT1-13` (`CP-09`, `CP-10`) |
| **Vehículos Tripulados / Tropas** *(externo)* | `[INFO]` / `[MAT]` | Bidireccional | Acompañamiento a unidades tripuladas, modo *Follow-Me*, remolcado pasivo (≥ 65 km/h) y transporte táctico de heridos (`CP-08`) y pertrechos (`CP-07`). | `RGEN-16`, `ROPE-05.d`, `ROPE-09`, `RLT1-13` |
| **Obstáculos del Entorno** *(entorno)* | `[INFO]` / `[MAT]` | Bidireccional | Detección sensorial (`NORMAL` y `SIGILOSO`), frenado automático progresivo e inhabilitación manual, y maniobra dinámica de evasión en tiempo real. | `RGEN-09`, `RGEN-17`, `ROPE-05.b`, `ROPE-06` |
| **Terreno y Climatología** *(entorno)* | `[MAT]` / `[PWR]` | Bidireccional | Tracción independiente por rueda, pendientes (frontal ≥ 60 %, lateral ≥ 30 %), obstáculo vertical (≥ 30 cm / 40 cm deseable), vadeo ≥ 0,75 m y agentes ambientales extremos (hasta `−30 °C` en §6). | `RGEN-06`, `RLT1-01..06`, `RLT1-10`, §6 |
| **Personal de Mantenimiento** *(externo)* | `[MAT]` / `[PWR]` / `[INFO]` | Bidireccional | Suministro de biocombustible 100 % (`RGEN-11`), recarga eléctrica (opcional enchufable `RGEN-18`), limpieza/mantenimiento de 1.er escalón, estiba y descarga de datos de misión. | `RGEN-07`, `RGEN-08`, `RGEN-11`, `RGEN-18`, `ROPE-01.c`, `ROPE-07.c` |

> **Nota:** Este diagrama está alineado con [`analisis_necesidad_UGV.md`](../analisis_necesidad_UGV.md), el guion docente de la Fase 1 y los requisitos auditados del pliego oficial `CPP 01/2026 AB` (`RGEN`, `RLT1`, `ROPE`, `RPdO`, `RNAV`, `RCOM` y `RSW`).
