# Design

## Contexto

`PlantaMotrizHibrida` declara cinco medidas de efectividad (MoEs) y cinco requisitos derivados que las acotan con estimaciones de partida. El autor quiere que en el modelo solo haya umbrales del pliego.

## Decisión

Se eliminan los requisitos y se mantienen los atributos.

- **Por qué se conservan los atributos**: las MoEs definen qué se va a medir en el dimensionado (masa, depósito, potencia del generador, descarga y energía de baterías). Quitarlas obligaría a volver a añadirlas después, y además ninguna estimación vive en el atributo: el valor estimado solo estaba en la restricción del requisito.
- **Por qué se eliminan los requisitos (y no se relajan a `true`)**: un requisito con restricción `{ true }` y un `satisfy` daría una trazabilidad falsa. Fue justo el problema que el cambio de cierre corrigió en `ReqExportacionEnergia`.
- **Alternativa descartada**: dejar los requisitos sin `satisfy`. Seguirían en el modelo y en la vista de requisitos con cifras no contractuales.

## Sintaxis SysML v2

- Se borran las cinco `requirement def` y las cinco líneas `satisfy requirement : Req...;`.
- Se cumple la lección de satisfacción única de `AGENTS.md`: no quedan `satisfy` huérfanos, y los que siguen (`RLT1-09`, `RGEN-19`, `RGEN-12`, `RGEN-18`) no cambian.
- El comentario `// Medidas de Efectividad (MoEs) del subsistema` pasa a decir que son medidas sin umbral, pendientes del dimensionado.

## Interfaces y unidades

No cambian: los tipos `Masa`, `Potencia` y `Energia` de `TiposBase`, y `Real` en litros para el depósito, como ahora. No cambia ningún puerto ni conexión.

## Compatibilidad

- No hay referencias a los cinco requisitos fuera de `03_planta_motriz.sysml` (comprobado con `grep` en `Modelos/`).
- `vistaRequisitos` deja de mostrar los cinco requisitos derivados. Cualquier otra diferencia en las vistas debe justificarse.
- Las vistas de interconexión y estructura de la planta no deberían cambiar, porque los requisitos no aparecen en ellas. Se comprobará.

## Validación

1. `spec42 check Modelos`: 0 errores y 0 avisos.
2. `spec42 diagram Modelos`: deben seguir saliendo las mismas 25 vistas, y todas deben renderizarse.
3. Comparar la salida de las vistas con la línea base de `main` y justificar cada diferencia.
4. `openspec validate retirar-moes-estimados-planta-motriz`.
