# Design

## Context

Ver `proposal.md` (sección *Why*) para la motivación. Actualmente el repositorio contiene 14 archivos `.sysml` en `Modelos/`, gestionados por un equipo operativo de 5 personas (`@juanuniovi`, `@josescobedov`, `@cesarbobes`, `@EloySuarezCostales`, `@PelayoPacheRodriguez`). La regla de coordinación vigente en `AGENTS.md` se apoyaba únicamente en los *issues* de GitHub, mientras que `README.md`, `app.js` y `docs/app.js` reflejaban información incompleta o heredada de etapas anteriores del proyecto.

## Goals / Non-Goals

**Goals:**
- Establecer una única fuente de verdad versionada en `AGENTS.md` y en `openspec/specs/coordinacion-entre-responsables/spec.md` con la asignación oficial de los 14 archivos `.sysml`.
- Equilibrar la carga de los 3 archivos hasta ahora sin asignación formal (`06`, `07`, `08`): asignar `07_uav_cenital.sysml` a `@PelayoPacheRodriguez` (menor carga actual y máxima afinidad técnica con `05_comunicaciones.sysml` por el canal relé RF) y asignar `06_estaciones_control.sysml` y `08_cargas_pago.sysml` a `@juanuniovi`.
- Mantener `00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` y la cabecera de `11_vistas.sysml` como archivos compartidos del equipo sin coordinador de referencia.
- Sincronizar `README.md`, `docs/README.md`, `app.js` y `docs/app.js` con el reparto oficial y con la lista real de 5 integrantes operativos.

**Non-Goals:**
- No se modifican archivos `.sysml`, sintaxis SysML v2, requisitos del pliego ni diagramas SVG.
- No se introducen cambios funcionales en el comportamiento del panel web más allá de renderizar correctamente los archivos compartidos sin asignarlos por defecto al primer elemento de `EQUIPO_CANONICO`.

## Decisions

### 1. Asignación de `06`, `07` y `08` por equilibrio de carga y afinidad técnica
- **Decisión**: asignar `07_uav_cenital.sysml` a `@PelayoPacheRodriguez` y `06_estaciones_control.sysml` + `08_cargas_pago.sysml` a `@juanuniovi`.
- **Justificación**:
  - `@EloySuarezCostales` lleva 3 archivos (`04_1`, `04_2`, `04_3`; ~30 KB, 19 `part def`).
  - `@josescobedov` lleva 2 archivos (`01`, `02`; ~7,9 KB, 10 requisitos).
  - `@cesarbobes` lleva `03_planta_motriz.sysml` (~8,4 KB, 9 `part def`, con el Issue `#4` abierto y amplia carga de Fase 2).
  - `@PelayoPacheRodriguez` lleva 1 archivo (`05_comunicaciones.sysml`; ~4,9 KB, Issue `#11` cerrado) y es además quien mantiene el `Canal3_Rele_UAV` que conecta directamente con `TranspondedorReleRadio` en `07_uav_cenital.sysml` (el archivo más ligero del repositorio, ~0,9 KB).
- **Alternativa descartada**: asignar `08_cargas_pago.sysml` a `@cesarbobes` (aumentaría la carga de quien tiene abierto el desarrollo de Planta Motriz) o asignar `06_estaciones_control.sysml` a Pelayo (mayor complejidad que `07_uav_cenital.sysml`).

### 2. Fuente canónica en `AGENTS.md` + espejo sincronizado en documentación y panel web
- **Decisión**: ubicar la tabla canónica directamente en la sección *«Coordinación entre responsables de subsistema»* de `AGENTS.md` (que todo agente lee al inicio) y replicarla en `README.md` y en el catálogo `ARCHIVOS_REPOSITORIO` de `app.js` / `docs/app.js`.
- **Justificación**: evita depender únicamente de *issues* históricos (algunos cerrados o inexistentes) y garantiza que cualquier agente o miembro conozca al instante el propietario de cada archivo offline y online.

### 3. Representación de archivos compartidos en `app.js` y `docs/app.js`
- **Decisión**: usar `autorId: "equipo"` en `ARCHIVOS_REPOSITORIO` para los archivos compartidos (`00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, `11_vistas.sysml`, `README.md`) y adaptar el renderizador de filas y el filtro de búsqueda en `app.js` para mostrar una insignia neutra **«Equipo / Compartido»** en lugar de hacer *fallback* a `EQUIPO_CANONICO[0]` (`@juanuniovi`).
- **Corrección de identidad en `EQUIPO_CANONICO`**: conservar únicamente los 5 integrantes operativos y actualizar el `loginPrincipal` de Pelayo a `"PelayoPacheRodriguez"` manteniendo `"pprguez2005-byte"` y `"pprguez2005"` en su array `alias` para que sus commits previos sigan asociándose correctamente.
- **Mantenimiento de paridad**: mantener `app.js` y `docs/app.js` byte a byte idénticos (`diff -q app.js docs/app.js` vacío).

### 4. Validación y compatibilidad
- Al no modificarse `Modelos/*.sysml`, la compatibilidad del modelo SysML v2 y de todos los requisitos contractuales del pliego queda intacta al 100 %.
- La validación consistirá en `openspec validate asignacion-responsables-sysml --strict`, comprobación de paridad `diff -q app.js docs/app.js`, verificación sintáctica JavaScript (`node --check app.js`) y revisión cruzada de los 14 archivos en todos los documentos actualizados.

## Risks / Trade-offs

- **[Duplicación entre `AGENTS.md`, `README.md` y `app.js` / `docs/app.js`]** → Mitigación: declarar `AGENTS.md` como fuente canónica y comprobar en la verificación que las tablas y listados coinciden exactamente en los 4 sitios.
- **[Modificación de `AGENTS.md` siendo archivo compartido]** → Mitigación: trabajar en la rama dedicada `docs/asignacion-responsables-sysml` (sin tocar `main`) para que el usuario revise, haga sus retoques adicionales y comparta el cambio con el equipo antes de fusionar.
- **[Desajuste entre tabla oficial y GitHub Issues para `06`, `07`, `08`]** → Mitigación: incluir en `tasks.md` una tarea opcional (sujeta a confirmación explícita) para crear los *issues* de subsistema correspondientes en GitHub.
