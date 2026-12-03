# Tasks

## 1. Comprobaciones previas

- [x] 1.1 Confirmar que la propuesta está aprobada por el autor y que se trabaja en la rama `feat/alimentacion-cabestrante-planta-motriz` con el árbol limpio salvo este cambio (`git status --short --branch`).
- [x] 1.2 Comprobar que `salidaAuxiliar` y `powerOutputAuxiliar` no existen aún en ningún archivo (`grep -rn "salidaAuxiliar\|powerOutputAuxiliar" Modelos`) y que `origin/main` no ha cambiado `03_planta_motriz.sysml` ni ha conectado ya `powerInputCabestrante` (`git fetch` y `git grep` sobre `origin/main`).

## 2. Modelo SysML (`Modelos/03_planta_motriz.sysml`)

- [x] 2.1 Añadir `port salidaAuxiliar : ElectricalPowerPort;` a `UnidadDistribucionPotencia`, tras `salidaExportacion`, con comentario de trazabilidad (`RGEN-23`, `RGEN-26`), y ampliar su `doc` para citar la salida auxiliar del cabestrante.
- [x] 2.2 Añadir `port powerOutputAuxiliar : ElectricalPowerPort;` a `PlantaMotrizHibrida`, tras `powerOutputPayload`, con comentario (`RGEN-23`, `RGEN-26`, Issue #31).
- [x] 2.3 Añadir `binding b_salida_auxiliar bind powerOutputAuxiliar = distribucionPotencia.salidaAuxiliar;` junto a los demás `binding` de contorno.
- [x] 2.4 Comprobar con `git diff main -- Modelos/03_planta_motriz.sysml` que solo hay añadidos (y la línea del `doc` ampliada): ningún puerto, parte, conexión, atributo ni requisito existente cambia.

## 3. Documentación del autor

- [x] 3.1 Actualizar `Modelos/plan_desarrollo_planta_motriz.md`: añadir `powerOutputAuxiliar` en la tabla de puertos de contorno y en la lista de enlaces con el contorno, y anotar que la conexión con `barcaza.powerInputCabestrante` en `09_sistema_ugv.sysml` está pendiente del acuerdo del equipo (Issue #31).

## 4. Validación con Spec42

- [x] 4.1 `spec42 check Modelos` (binario de la extensión): 0 errores y 0 avisos.
- [x] 4.2 `spec42 diagram Modelos`: deben aparecer las mismas 25 vistas. Renderizar cada una con `spec42 diagram --view <vista> --kind <tipo> Modelos`: todas sin error.
- [x] 4.3 Comparar los SVG con la línea base. Confirmar que `vistaConexionesPlantaMotriz` y `vistaEstructuraPlantaMotriz` muestran `powerOutputAuxiliar` / `salidaAuxiliar`, y documentar y justificar cualquier otra vista que cambie.

## 5. Trazabilidad y consolidación

- [x] 5.1 `grep -n "satisfy" Modelos/03_planta_motriz.sysml`: no se añade ningún `satisfy` (regla de satisfacción única; `RGEN-23`/`RGEN-26` siguen satisfechos solo en `01_barcaza.sysml`).
- [x] 5.2 `git diff main --stat`: solo `Modelos/03_planta_motriz.sysml`, `Modelos/plan_desarrollo_planta_motriz.md` y los artefactos de este cambio.
- [x] 5.3 `openspec validate alimentacion-cabestrante-planta-motriz` sin errores.
- [x] 5.4 Un único commit funcional en la rama, sin coautor y sin `push` (lo hace el autor).

## Workflow follow-up

- Redactar el comentario para el Issue #31 (decisión D5 de `design.md`) y publicarlo solo con la confirmación del autor.
- Archivar con `opsx-archive` cuando el autor apruebe la implementación.
- Cierre: consultar al autor si quiere cerrar el Issue #31 (o dejarlo abierto hasta que el equipo añada la conexión en `09_sistema_ugv.sysml`), fusionar en `main` y hacer `push`, y borrar la rama local y la remota.

## Registro de validación (2026-12-03)

- `git diff main -- Modelos/03_planta_motriz.sysml`: solo añade `salidaAuxiliar`, `powerOutputAuxiliar` y `b_salida_auxiliar` y amplía el `doc` de `UnidadDistribucionPotencia`. Ningún otro elemento cambia. No hay ningún `satisfy` en el archivo (regla de satisfacción única respetada).
- `spec42 check Modelos` (elan8.spec42 0.61.1, binario de la extensión): `Checked 15 document(s): 0 error(s), 0 warning(s), 0 info(s)`, igual que la línea base.
- `spec42 diagram Modelos`: las mismas 25 vistas; las 25 se renderizan sin error y sin mensajes en stderr.
- Comparación con la línea base: 18 vistas idénticas byte a byte. Cambian 7, todas porque exponen `PlantaMotrizHibrida` o la parte `plantaMotriz`:
  - `vistaConexionesPlantaMotriz`: aparecen `salidaAuxiliar`, `powerOutputAuxiliar` y el enlace `b_salida_auxiliar`.
  - `vistaEstructuraPlantaMotriz`: aparecen los dos puertos nuevos.
  - `vistaEstructuraPlataforma`: el bloque de puertos de la planta pasa de 5 a 6 miembros.
  - `vistaConexionesPlataforma`, `vistaConexionesPlantaMotrizSistema`, `vistaConexionesSoI` y `vistaConexionesBarcazaRodaje`: aparecen los puertos nuevos y el `binding`. El maquetador recoloca el diagrama y cambia qué etiquetas de conexión (truncadas) llegan a dibujarse. No desaparece ninguna conexión: en las cinco vistas de interconexión que cambian, el número de aristas sube exactamente en 1 (el nuevo `b_salida_auxiliar`): 17→18, 52→53, 79→80, 87→88 y 79→80. Los identificadores internos de arista se renumeran y cambia la colocación de los rótulos.
- `git diff main --stat`: solo `Modelos/03_planta_motriz.sysml`, `Modelos/plan_desarrollo_planta_motriz.md` y los artefactos de este cambio.
