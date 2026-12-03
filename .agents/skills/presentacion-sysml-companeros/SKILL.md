---
name: presentacion-sysml-companeros
description: Genera una presentación HTML autónoma, visual y sencilla en modo oscuro/neón para enseñar a los compañeros del equipo el estado de uno o varios subsistemas SysML v2 (bloques, conexiones, fotos técnicas reales, diagramas exportados de Spec42, issues y avance por fases), sin entrar en excesivo detalle técnico. Usar cuando el usuario pida una presentación rápida, diapositivas HTML o resumen visual de su subsistema para el equipo.
---

# Presentación Visual SysML v2 para Compañeros

Esta skill guía la creación de presentaciones HTML autónomas, simples y muy visuales para explicar a los compañeros del equipo el trabajo realizado en cualquier subsistema de `Modelos/*.sysml`.

## 1. Principios editoriales (qué mostrar y qué evitar)

- **Centrarse en lo que hay y lo nuevo**, no en listas largas de "antes vs. después".
- **Priorizar lo visual sobre el texto:** fotos reales/técnicas del hardware, diagramas reales de Spec42 y esquemas simples de bloques/conexiones.
- **Explicaciones simples y directas:** máximo 3–4 tarjetas cortas o bullets de 1–2 líneas por diapositiva. Recortes de código SysML de máximo 10–12 líneas.
- **Visibilizar el trabajo de equipo:** destacar siempre qué issues se han cerrado, qué issues de dependencia están abiertos con otros responsables y qué bloques conectan con el resto de la plataforma (`09_sistema_ugv.sysml`).

## 2. Estilo visual obligatorio (Modo Oscuro / Neón cómodo)

- **Paleta base:**
  - Fondo general: `#070b14`
  - Superficies/tarjetas: `#0f1626` y `#151f33`
  - Bordes sutiles: `#23304a`
  - Texto principal: `#eef2ff` · Texto secundario: `#94a3b8`
- **Acentos neón con significado semántico:**
  - Cian `#22d3ee`: bloques propios, arquitectura y bus de datos/control.
  - Verde `#34d399`: potencia eléctrica, validaciones Spec42 OK e issues cerrados.
  - Ámbar `#fbbf24`: uniones mecánicas e issues de dependencia abiertos con compañeros.
  - Violeta `#a78bfa`: Fase 3 (`SR-*`, `dependency`, trazabilidad hacia `00_problema.sysml`).
- **Interactividad mínima funcional:**
  - Navegación con botones `← Anterior` / `Siguiente →` y teclado (`ArrowLeft`, `ArrowRight`, `Space`, `Escape`).
  - Barra de progreso superior y contador `N / Total`.
  - Lightbox al hacer clic sobre cualquier diagrama o foto para ampliarlo en pantalla completa.

## 3. Estructura recomendada (5–6 diapositivas)

1. **Portada y estado del trabajo:**
   - Nombre del subsistema y responsable (`AGENTS.md`).
   - 4 KPIs visuales: issues cerrados/abiertos, validación Spec42 (`0` errores/avisos), número de vistas propias y fase actual.
   - Resumen en 3 tarjetas del progreso por fases.
2. **Qué es físicamente el subsistema (diapositiva visual con fotos):**
   - 2 fotos reales o técnicas de los componentes clave (p. ej. ruedas/suspensión, chasis en V, motor híbrido, sensores LiDAR/cámaras, antenas, estación de control o UAV) en tarjetas con 1 título y 1 frase sencilla cada una.
   - 4 minitarjetas inferiores resumiendo las redes (mecánica, potencia, control) y los datos clave del pliego.
3. **Bloques y Conexiones del subsistema (diagramas reales de Spec42):**
   - Exportar las vistas BDD (`GeneralView`) e IBD (`InterconnectionView`) del subsistema con `spec42 diagram Modelos --view <vista>`.
   - Colocarlas lado a lado (ampliables con clic) junto a una breve leyenda de los bloques principales.
   - Si el usuario trabaja en 2 subsistemas, dedicar una diapositiva a cada uno.
4. **Encaje con el equipo e Issues de dependencia:**
   - Esquema SVG limpio mostrando cómo se conecta el subsistema propio con los subsistemas de otros compañeros (`09_sistema_ugv.sysml`).
   - Recuadro destacado en ámbar con los issues de dependencia abiertos (número de issue, responsable `@usuario`, qué puerto/dato se solicita).
5. **Avance de fase y próximos pasos:**
   - Si aplica Fase 3: esquema visual de trazabilidad `Pliego → 00_problema.sysml (SN/MOE/Func) → SR-* → Bloque` + recorte breve de un `SR-*` real.
   - Hoja de ruta clara de los bloques pendientes.

## 4. Reglas técnicas para imágenes, SVGs y entrega

1. **Archivo 100 % autónomo (single-file HTML):**
   - Todo el CSS y JS inline dentro del `.html`.
   - Incrustar fotos (`.jpg`/`.png`) y diagramas de Spec42 (`.svg`) en Base64 (`data:image/...;base64,...`) para que el archivo pueda abrirse o enviarse a cualquier compañero sin romper enlaces ni levantar servidores.
2. **Obtención de fotos reales/técnicas:**
   - Opción A: generar fotos técnicas en estudio oscuro (`#0b1120`, relación `16:9`, sin texto ni etiquetas) con el subagente generador de imágenes si hay cuota disponible.
   - Opción B (o respaldo): descargar fotos libres de Wikimedia Commons (`https://commons.wikimedia.org/wiki/Special:FilePath/<NombreArchivo>?width=1000` enviando cabecera `User-Agent`).
3. **Adaptación de diagramas Spec42 a modo oscuro:**
   - Exportar los SVGs usando el binario de `spec42` disponible en el equipo (sin guardar rutas absolutas de usuario en el repositorio).
   - Aplicar `filter: invert(0.91) hue-rotate(180deg) contrast(1.06);` sobre las imágenes `<img>` de diagramas Spec42 para integrarlos en el fondo oscuro sin recuadros blancos.
4. **Ubicación de salida:**
   - Si el usuario pide una presentación rápida local, guardarla en su carpeta de Descargas y eliminar cualquier carpeta temporal auxiliar.
   - Guardarla en `entregables/<subsistema>/` del repositorio únicamente cuando el usuario lo pida de forma explícita.
