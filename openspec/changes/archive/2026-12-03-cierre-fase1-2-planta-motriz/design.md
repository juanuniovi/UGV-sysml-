# Design

## Context

Ver `proposal.md`. Rama `feat/cierre-fase1-2-planta-motriz`, creada desde `main` (`6cda64a`). Línea base de Spec42 (`elan8.spec42` 0.61.1): 0 errores, 0 avisos, 25 de 25 vistas.

El patrón de los compañeros para las Fases 1 y 2 (`02_tren_rodaje.sysml`, `01_barcaza.sysml`) es: atributos de MoE en el bloque ensamblado, `action def` de flujo funcional alineada con la función conceptual de `Problema`, `perform action` en el ensamblado y `satisfy` únicos en el mismo bloque. Se sigue ese patrón.

## Goals / Non-Goals

**Goals:** cumplir el Issue #25 dentro de `03_planta_motriz.sysml`, sin tocar archivos ajenos, con trazabilidad al pliego auditada.

**Non-Goals:** dimensionado tecnológico (tensión del bus, química de batería, productos comerciales), conexiones en `09_sistema_ugv.sysml`, cambios en `TiposBase` o `Problema`.

## Decisions

### D1. Atributos solo en `PlantaMotrizHibrida`
Las MoEs del Issue #25 son del subsistema, no de cada bloque. Ponerlas en el ensamblado mantiene la spec vigente («Sin dimensionado en esta fase» para las `part def` internas) y sigue el patrón de `SubsistemaTrenRodaje` (`masaTotalKg`, prestaciones en el ensamblado).

### D2. Requisitos con `subject planta : PlantaMotrizHibrida` y `satisfy` sin `by`
Todos los requisitos de la planta tienen por sujeto el ensamblado, así que se satisfacen en `PlantaMotrizHibrida` sin `by <parte>`. Se evita cualquier `satisfy` en el contenedor (`09_sistema_ugv.sysml`), cumpliendo la regla de satisfacción única.

### D3. `RGEN-12` y `RGEN-18` como atributos booleanos más estructura
Las capacidades de recarga son cualitativas. Se expresan con booleanos (`recargaPorMotorCombustion`, `recargaPorFrenadaRegenerativa`, `recargaEnchufable`), igual que `incluyePuntosEslingas` en `01_barcaza.sysml`, y la estructura (conexiones y puertos) muestra el camino físico.

### D4. Recarga externa directa al bus de alta tensión
`entradaRecargaExterna` entra en `UnidadDistribucionPotencia` (recarga en continua con cargador fuera del vehículo). Así no se añade una novena parte, que obligaría a modificar el requisito «Bloques generales» (ocho partes). Si el dimensionado decide un cargador embarcado, se intercala sin cambiar el puerto de contorno.

### D5. Nombres de los puertos de contorno
Se sigue el estilo de los existentes (inglés, `powerInput…`/`powerOutput…`): `powerInputRecargaExterna` y `fuelRefillInlet`. Los puertos internos van en español, como el resto (`entradaRecargaExterna`, `bocaRepostaje`).

### D6. Boca de repostaje conjugada
`DepositoCombustible.salidaCombustible` es `PuertoCombustible` (sale combustible) y `motor.entradaCombustible` es `~PuertoCombustible`. Por coherencia, la boca (entra combustible) es `~PuertoCombustible`, y el puerto de contorno, enlazado por `binding`, tiene el mismo tipo.

### D7. Volumen del depósito como `Real`
`TiposBase` no tiene magnitud de volumen y es un archivo compartido. Se usa `capacidadDepositoL : Real` con la unidad en el nombre, como `parNominalNm : Real` en el tren de rodaje. Si el equipo añade `Volumen`, se podrá retipar.

### D8. Flujo funcional del PMS como acciones
```sysml
action def GenerarYGestionarEnergia {
    doc /* ... alineado con Problema::Func_GenerarYGestionarEnergia ... */
    action operarModoHibridoNormal;        // RGEN-11
    action operarModoPuramenteElectrico;   // RGEN-13
    action regenerarEnergiaFrenada;        // RGEN-12
    action exportarEnergia;                // RGEN-19 [OPCIONAL]
    action recargarDesdeRedExterna;        // RGEN-18 [OPCIONAL]
}
```
Mismo nivel de detalle que `DesplazarseTodoterreno`. No se modelan transiciones: los modos de propulsión ya están en `10_comportamiento.sysml`.

### D9. Commits pequeños por bloque
Un commit por bloque de `tasks.md`, con mensaje de una línea. Cada commit deja el modelo con 0 errores y 0 avisos en Spec42.

## Sintaxis de los requisitos nuevos

```sysml
requirement def ReqRecargaBaterias {
    subject planta : PlantaMotrizHibrida;
    doc /* Las baterias deben ser recargables por medio del motor de combustion interna y a traves de la energia regenerada en las frenadas (RGEN-12). */
    require constraint { planta.recargaPorMotorCombustion and planta.recargaPorFrenadaRegenerativa }
}

requirement def ReqMasaPlantaMotriz {
    subject planta : PlantaMotrizHibrida;
    doc /* Requisito derivado de diseno interno (mas restrictivo que el pliego): ... (RLT1-06, RLT1-08). */
    require constraint { planta.masaSubsistemaKg <= 2500.0 }
}
```

## Compatibilidad

- Sin cambios de nombres existentes: `09_sistema_ugv.sysml` y `11_vistas.sysml` siguen resolviendo.
- `Energia :> Real`: retipar `capacidadBateriaKWh` no rompe ningún uso (nadie la referencia fuera del archivo; se comprobará con `grep`).
- Los puertos de contorno nuevos quedan sin conectar en `PlataformaUGV`; hoy ya hay puertos así (`powerOutputAuxiliar`) con 0 avisos.

## Validación

Tras cada commit: `spec42 check Modelos`. Al final: `spec42 diagram Modelos`, renderizar las 25 vistas, comparar con la línea base, `grep` de `satisfy` duplicados y `openspec validate`.
