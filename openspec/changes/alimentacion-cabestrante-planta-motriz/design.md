# Design

## Context

Ver `proposal.md`. Estado de partida, comprobado el 2026-12-03 en la rama `feat/alimentacion-cabestrante-planta-motriz`, creada desde `main` (`d0eb788`, sincronizada con `origin/main`):

- `Modelos/01_barcaza.sysml` (ajeno): `CabestranteAutoRecuperacion` tiene `powerInput : ElectricalPowerPort` y `potenciaConsumoKW : Potencia` (sin valor). `BarcazaEstructural` lo saca al contorno con `powerInputCabestrante : ElectricalPowerPort` (conexión `c_barcaza_power_cabestrante`).
- `Modelos/09_sistema_ugv.sysml` (compartido): `PlataformaUGV` no conecta `barcaza.powerInputCabestrante` con nada.
- `Modelos/03_planta_motriz.sysml` (del autor): `UnidadDistribucionPotencia` tiene tres salidas (`salidaTraccion`, `salidaBajaTension`, `salidaExportacion`) además de `entradaGenerador` y `puertoBaterias`. `PlantaMotrizHibrida` tiene cinco puertos de contorno (`chassisMount`, `powerOutputTraction`, `powerOutputAvionics`, `powerOutputPayload`, `controlBus`) enlazados con `binding`.
- Línea base de Spec42 (`elan8.spec42` 0.61.1, binario de la extensión): `Checked 15 document(s): 0 error(s), 0 warning(s), 0 info(s)`; 25 vistas listadas y las 25 renderizadas sin error. SVG guardados fuera del repositorio para comparar.

## Goals / Non-Goals

**Goals:**
- Dar al cabestrante una fuente de potencia propia en la planta motriz, separada de la aviónica y de la exportación.
- Dejar el puerto listo para que el equipo lo conecte en `09_sistema_ugv.sysml` con una sola línea.

**Non-Goals:**
- Editar `09_sistema_ugv.sysml`, `01_barcaza.sysml` o `11_vistas.sysml`.
- Dimensionar tensión o potencia (ni de la salida ni del cabestrante).
- Añadir requisitos con identificador del pliego o `satisfy` (los de `RGEN-23`/`RGEN-26` ya los satisface la barcaza).

## Decisions

### D1. Salida directa del bus de alta tensión, sin convertidor propio
`salidaAuxiliar` sale directamente de `UnidadDistribucionPotencia`, igual que `salidaTraccion`. Los cabestrantes eléctricos de esa capacidad son de motor de varios kW; colgarlos del bus de alta tensión evita dimensionar un segundo convertidor. Si en el dimensionado se decide alimentarlo a otra tensión, se podrá intercalar un convertidor dentro de la planta sin cambiar el puerto de contorno `powerOutputAuxiliar` ni la conexión del sistema.

*Alternativas descartadas* (decisión del autor, ver `proposal.md`): reutilizar `powerOutputAvionics` (picos de corriente sobre el bus de la aviónica) o `powerOutputPayload` (consume el margen de exportación de `RGEN-19` y mezcla cargas internas con externas).

### D2. Nombre genérico `powerOutputAuxiliar`
Se usa «auxiliar» y no «cabestrante» en el puerto de contorno, siguiendo la sugerencia del propio Issue #31 y el estilo de los demás puertos (`powerOutputAvionics`, `powerOutputPayload`, que nombran el tipo de salida, no el consumidor). El destino se documenta en el comentario. Así la salida puede reutilizarse para otros auxiliares internos del vehículo si el equipo lo decide, sin renombrar.

### D3. `binding` en lugar de `connection` para el contorno
Se sigue el patrón existente (`b_salida_traccion`, `b_salida_avionica`, `b_salida_carga`): el puerto de contorno es el mismo punto que el puerto interno, así que se usa `binding ... bind powerOutputAuxiliar = distribucionPotencia.salidaAuxiliar;`.

### D4. Sin enlace de datos nuevo
El PMS ya gobierna la unidad de distribución por `c_pms_distribucion`; habilitar o cortar `salidaAuxiliar` es una función de esa misma unidad. No se añade puerto de datos.

### D5. Coordinación con el equipo
Tras implementar, se redacta un comentario para el Issue #31 que indica que `powerOutputAuxiliar` está disponible y sugiere la línea para `PlataformaUGV` en `09_sistema_ugv.sysml`:

```sysml
connection c_power_cabestrante connect plantaMotriz.powerOutputAuxiliar to barcaza.powerInputCabestrante;
```

El comentario solo se publica con la confirmación del autor. La decisión de añadir esa conexión y de mostrarla en alguna vista corresponde al equipo.

## Sintaxis SysML v2

```sysml
part def UnidadDistribucionPotencia {
    doc /* ... y la reparte hacia traccion, baja tension, exportacion y la salida auxiliar del cabestrante de autorrecuperacion (RLT1-09, RGEN-23/26) ... */
    ...
    port salidaExportacion : ElectricalPowerPort;
    port salidaAuxiliar : ElectricalPowerPort;   // Cabestrante de autorrecuperacion de la barcaza (RGEN-23, RGEN-26)
    port datosGestion : DataBusPort;
}

part def PlantaMotrizHibrida {
    ...
    port powerOutputPayload : ElectricalPowerPort;
    port powerOutputAuxiliar : ElectricalPowerPort; // Cabestrante de autorrecuperacion (RGEN-23, RGEN-26; Issue #31)
    ...
    binding b_salida_auxiliar bind powerOutputAuxiliar = distribucionPotencia.salidaAuxiliar;
}
```

Tipos: `ElectricalPowerPort` de `TiposBase`, ya importado con `private import TiposBase::*;`. No se añaden imports.

## Compatibilidad

- Solo se añaden elementos; ningún nombre existente cambia, así que `09_sistema_ugv.sysml`, `11_vistas.sysml` y los demás archivos siguen resolviendo igual.
- Los requisitos de la spec `planta-motriz` se mantienen: «Bloques generales» (siguen ocho partes, sin atributos de dimensionado), «Salidas de potencia por los puertos de contorno existentes» (los tres `binding` intactos) y «Preservación de requisitos y contorno existentes» (los cinco puertos actuales intactos, `ReqPotenciaMinimaPlataforma` y `ReqExportacionEnergia` sin cambios).
- Un puerto de contorno sin conectar en `PlataformaUGV` no genera avisos en Spec42 (hoy ya existe `powerInputCabestrante` sin conectar con 0 avisos); se comprobará en la validación.

## Validación

1. `spec42 check Modelos`: 0 errores y 0 avisos.
2. `spec42 diagram Modelos`: las mismas 25 vistas. Renderizar las 25 con `--view`.
3. Comparar con la línea base: solo deben cambiar `vistaConexionesPlantaMotriz` y `vistaEstructuraPlantaMotriz` (y, si exponen la planta completa, las vistas de plataforma que muestran sus puertos); cualquier otra diferencia se documenta y justifica.
4. `git diff main --stat`: solo `Modelos/03_planta_motriz.sysml`, `Modelos/plan_desarrollo_planta_motriz.md` y `openspec/changes/alimentacion-cabestrante-planta-motriz/`.
5. `openspec validate alimentacion-cabestrante-planta-motriz`.
