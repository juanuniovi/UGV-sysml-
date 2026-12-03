# Spec Delta

## ADDED Requirements

### Requirement: Salida auxiliar de potencia para el cabestrante de autorrecuperación
`PlantaMotrizHibrida` SHALL exponer un puerto de contorno `powerOutputAuxiliar`, enlazado con la salida `salidaAuxiliar` de la unidad de distribución (alta tensión), para alimentar el cabestrante de la barcaza (`RGEN-23`, `RGEN-26`, Issue #31). Será independiente de `powerOutputAvionics` y `powerOutputPayload` y SHALL NOT llevar aún atributos de tensión ni potencia.

#### Scenario: Salida auxiliar enlazada con el bus de alta tensión
- **WHEN** se inspecciona `PlantaMotrizHibrida` en la vista de interconexión de la planta motriz
- **THEN** MUST verse el puerto `powerOutputAuxiliar` enlazado con `distribucionPotencia.salidaAuxiliar`, sin pasar por el convertidor de baja tensión ni por el módulo de exportación.

#### Scenario: Gestión por el PMS
- **WHEN** el PMS debe habilitar o cortar la alimentación del cabestrante
- **THEN** el modelo MUST permitir trazar la orden por el enlace existente `c_pms_distribucion` hasta la unidad de distribución que contiene `salidaAuxiliar`, sin añadir enlaces de datos nuevos.

#### Scenario: Sin regresiones en las salidas existentes
- **WHEN** se ejecuta `spec42 check Modelos` y se renderizan todas las vistas tras añadir la salida auxiliar
- **THEN** el resultado MUST ser 0 errores y 0 avisos, todas las vistas MUST renderizarse, y los puertos `powerOutputTraction`, `powerOutputAvionics`, `powerOutputPayload`, `chassisMount` y `controlBus` y sus enlaces MUST seguir sin cambios.

#### Scenario: Conexión con la barcaza pendiente de acuerdo
- **WHEN** se busca la conexión entre `plantaMotriz.powerOutputAuxiliar` y `barcaza.powerInputCabestrante`
- **THEN** MUST NOT declararse en este cambio, porque pertenece al archivo compartido `09_sistema_ugv.sysml` y se acuerda con el equipo en el Issue #31.
