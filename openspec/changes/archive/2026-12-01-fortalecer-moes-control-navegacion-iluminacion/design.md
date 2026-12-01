# Design

## Context

Véase `proposal.md` (sección *Why*) para la motivación del cambio. Los paquetes `SubsistemaControl` (`Modelos/04_1_control.sysml`), `SubsistemaNavegacion` (`Modelos/04_2_navegacion.sysml`) y `SubsistemaIluminacion` (`Modelos/04_3_iluminacion.sysml`) ya importan `ScalarValues::*` y `TiposBase::*` mediante `private import`, y definen sus `part def`, puertos, conexiones internas, acciones y requisitos trazables. En `Modelos/00_tipos_base.sysml` existen los tipos físicos `Masa`, `Potencia`, `Tension`, `Velocidad` y `Longitud`.

## Goals / Non-Goals

**Goals:**
- Dotar a `04_1_control.sysml`, `04_2_navegacion.sysml` y `04_3_iluminacion.sysml` de atributos MoE explícitos, tipados con `TiposBase` (`Masa`, `Potencia`, `Longitud`) y `ScalarValues::Real`, manteniendo la convención de nombres y unidades del repositorio (`masa...Kg`, `potenciaConsumoWatts`, `...Metros`, `...Deg`, `...Hz`, `...Ms`).
- Preservar íntegramente puertos, `binding`, `connection`, `action`, `requirement def` y relaciones `satisfy` existentes, así como la compatibilidad con `09_sistema_ugv.sysml` y `11_vistas.sysml`.

**Non-Goals:**
- No se modifican archivos de otros subsistemas ni archivos compartidos (`00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, `11_vistas.sysml`).
- No se sustituyen las restricciones `require constraint { true }` ni se actualiza `README.md` en este cambio; esas partes quedan separadas para no mezclar el diseño de MoEs con la formalización de restricciones contractuales o documentación.
- No se fijan umbrales numéricos contractuales sin auditar contra `docs/`.

## Decisions

1. **Tipado de magnitudes físicas con `TiposBase`**:
   - Todo atributo de masa usa `TiposBase::Masa` (kg), todo consumo eléctrico usa `TiposBase::Potencia` (W) y toda distancia/alcance usa `TiposBase::Longitud` (m).
   - Las magnitudes sin tipo dedicado en `TiposBase` (frecuencias en Hz, latencias en ms, ángulos en grados, porcentajes, flujo luminoso en lúmenes y desaceleración en m/s²) usan `ScalarValues::Real` con sufijo de unidad explícito en el identificador del atributo (`Hz`, `Ms`, `Deg`, `Porcentaje`, `Lumenes`, `Ms2`), evitando modificar el archivo compartido `00_tipos_base.sysml` (regla de coordinación de archivos compartidos en `AGENTS.md`).
   - *Alternativa descartada*: añadir `Frecuencia` o `Tiempo` a `00_tipos_base.sysml`, lo cual requeriría acuerdo del equipo sobre un archivo compartido.

2. **MoEs sin valores literales fijos salvo invariantes de definición**:
   - Se fijan únicamente los valores invariantes ya definidos por diseño del subsistema (`anguloCoberturaDeg : Real = 360.0`, `rangoRegulacionMinPorcentaje : Real = 0.0`, `rangoRegulacionMaxPorcentaje : Real = 100.0`).
   - El resto de atributos MoE se declaran tipados (sin valores arbitrarios de maqueta) para que puedan recibir valores de configuración o ser evaluados en restricciones futuras sin violar la regla anti-arrastre de `AGENTS.md`.

3. **Estrategia de validación**:
   - Verificar sintaxis y semántica SysML v2 con Spec42 (`spec42 check Modelos`) y renderizado de vistas (`spec42 diagram Modelos --view ...`), o documentar explícitamente la validación pendiente si `spec42` CLI no está disponible en el entorno.

## Risks / Trade-offs

- **Herramienta Spec42 CLI ausente en el entorno de terminal**: Se ha comprobado que `spec42` no está en el `PATH` de la terminal actual ni instalado como extensión local en `.vscode/extensions` de este equipo. → **Mitigación**: Realizar revisión sintáctica exhaustiva de las declaraciones SysML v2 y documentar claramente en el cierre y en `tasks.md` la validación pendiente con Spec42 antes de fusionar a `main`.
- **Nombres de atributos en vistas existentes**: Añadir atributos a `part def` es compatible con `GeneralView` e `InterconnectionView`, aunque conviene verificar con Spec42 que las vistas conjuntas (`vistaEstructuraNavegacionControl`, `vistaConexionesNavegacionControl`) siguen renderizándose sin advertencias.
