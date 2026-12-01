# Design

## Context

Ver `proposal.md` (sección *Why*) para la motivación. El modelo actual (`Modelos/01_barcaza.sysml` a `10_comportamiento.sysml`) cubre el dominio de la solución pero carece de `package Problema`. La ficha `entregables/Fase1/analisis_necesidad_UGV.md` ya fijó las 11 necesidades `SN-*`, los 18 `MoE-*`, la frontera del SoI Lote 1 y las 7 misiones del `Anexo I` §6.

## Goals / Non-Goals

**Goals:**
- Crear un archivo `Modelos/00_problema.sysml` **ligero, conciso (~200–250 líneas) y 100 % fiel al pliego**, sin inflar ni duplicar los requisitos detallados de `01`–`09`.
- Exponer en el nivel superior de `package Problema` todos los destinos de trazabilidad que necesitará la Fase 3 (`Problema::SN_*`, `Problema::MOE_*`, `Problema::UC_*`, `Problema::Func_*`, `Problema::Subsistema*Conceptual`).
- Emplear exclusivamente construcciones SysML v2 ya comprobadas en Spec42 dentro de este repositorio (`requirement def`, `part def`, `port`, `connection`, `use case def`, `action def`, `attribute def`, `private import`).
- Mantener la tabla oficial de responsables (`AGENTS.md`, `README.md`, `docs/README.md`, `app.js`, `docs/app.js`, `coordinacion-entre-responsables`) 100 % sincronizada con los 15 archivos `.sysml`.

**Non-Goals:**
- No se añaden secuencias de mensajes detalladas ni diagramas de actividad extensos en `00_problema.sysml` (priorizando ligereza y mantenibilidad).
- No se modifican `00_tipos_base.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` ni ningún archivo `01`–`08`.
- No se modifica la cabecera compartida de `Modelos/11_vistas.sysml`.

## Decisions

### 1. Símbolos planos en el nivel superior de `package Problema`
- **Decisión**: declarar `SN_*`, `MOE_*`, `UC_*`, `Func_*` y `Subsistema*Conceptual` directamente en `package Problema` (sin subpaquetes anidados).
- **Justificación**: coincide exactamente con la sintaxis del ejemplo oficial de Fase 3 (`Problema::SN_OPS_05`, `Problema::MOE_03`, `Problema::SubsistemaSuspensionConceptual`), acorta las cláusulas `dependency` en todos los subsistemas y simplifica los `expose` en vistas.

### 2. Representación de `MOE_01..MOE_18` como `attribute def` tipados con `TiposBase` / `ScalarValues`
- **Decisión**: definir cada MoE como `attribute def MOE_XX :> <Tipo> { doc /* Umbral, objetivo y cláusula */ }` y referenciarlos en `SistemaUGV_Problema`, en lugar de declararlos como `requirement def`.
- **Justificación**: distingue limpiamente los parámetros/métricas (`Parameters`: MoEs) de las necesidades (`Requirements`: `SN_*`), evita contaminar vistas de requisitos o generar avisos de `require constraint` vacíos en Spec42, y permite usar `TiposBase::Masa`, `Potencia`, `Velocidad` y `Longitud` coherentemente con `openspec/config.yaml`.

### 3. Contexto caja negra alineado al SoI contractual completo (`Anexo I` §1.3)
- **Decisión**: `SistemaUGV_Problema` representa el Sistema UGV completo (Vehículo + PMP + CPT + UAV + Cargas en alcance), rodeado por los actores humanos (`OperadorPMP`, `OperadorCPT`, `MantenedorLogistica`), sistemas externos (`UnidadesSuperiores`, `OtrosUxVExternos`, `VehiculosTripuladosYTropas`, `InfraestructuraComunicacionesYGNSS`, `MediosTransporteEstrategico`) y entorno (`EntornoTerrenoYObstaculos`), conectados mediante puertos de alto nivel tipados con `DataBusPort`, `RFPort`, `ElectricalPowerPort` y `MechanicalMountPort` de `TiposBase`.
- **Justificación**: evita crear docenas de puertos locales ad-hoc en `00_problema.sysml` manteniendo el archivo ligero y alineado con `SistemaUGVPesadoDual` (`09_sistema_ugv.sysml`).

### 4. Vistas de `Problema` sin tocar la cabecera de `11_vistas.sysml`
- **Decisión**: añadir `vistaContextoProblema` (`InterconnectionView`) y `vistaArquitecturaConceptual` (`GeneralView`) al final de `Modelos/11_vistas.sysml` usando nombres cualificados (`expose Problema::ContextoSistemaUGV;` y `expose Problema::ArquitecturaConceptualUGV;`).
- **Justificación**: aplica la convención de `AGENTS.md` y preserva intactas todas las vistas previas.

### 5. Validación y compatibilidad
- `Modelos/00_problema.sysml` no importa `01`–`10` ni contiene cláusulas `satisfy`, por lo que no puede introducir ciclos ni duplicaciones de `satisfy`.
- Validación requerida: `spec42 check Modelos` (0 errores, 0 avisos) + `spec42 diagram Modelos --view <vista>` para todas las vistas. Dado que en este entorno de ejecución el binario `spec42` no es accesible desde la consola, se ejecutará un chequeo estructural/léxico y se dejará documentada la validación pendiente con Spec42 para el autor antes de integrar en `main`.

## Risks / Trade-offs

- **[Validación de Spec42 pendiente en entorno sin CLI accesible]** → Mitigación: reutilizar exclusivamente sintaxis SysML v2 ya verificada con 0 errores en este mismo repositorio (`0b9c268` y `01`–`11`) y avisar explícitamente al autor para correr `spec42 check Modelos` y renderizar las vistas antes del merge a `main`.
- **[Edición de `AGENTS.md` para registrar `00_problema.sysml`]** → Mitigación: cambio estrictamente aditivo de 1 fila en la tabla oficial, trabajado en rama dedicada y sometido a revisión antes de fusionar.
