# cargas-pago-modulares Specification

## Purpose
Requisitos y trazabilidad del subsistema de cargas de pago modulares (`SubsistemaCargasPago`, `Modelos/08_cargas_pago.sysml`): masa máxima por módulo derivada de `RLT1-07` y correspondencia de los módulos con las cargas de pago `CP-05`, `CP-07` y `CP-08` de `RLT1-13` (Anexo I §3.2.2).

## Requirements

### Requirement: Masa maxima de un modulo de carga de pago derivada de RLT1-07
Cada módulo de carga de pago (`SubsistemaCargasPago::CargaPagoModular` y sus especializaciones) SHALL tener una masa (`masaModuloKg`, tipo `TiposBase::Masa` en kg) no superior a 2.000 kg. Así no excede la capacidad de carga mínima que `RLT1-07` exige a la plataforma. El requisito SHALL denominarse `ReqMasaMaximaModulo` y su `doc` SHALL identificarlo como requisito derivado de `RLT1-07`, no como su formalización directa (que corresponde a `SistemaUGV::ReqCapacidadCargaMinimaPlataforma`).

#### Scenario: Modulo dentro del limite
- **WHEN** se evalúa un módulo con `masaModuloKg = 1500.0`
- **THEN** el módulo MUST satisfacer `ReqMasaMaximaModulo` (`masaModuloKg <= 2000.0`).

#### Scenario: Modulo que excede el limite
- **WHEN** se evalúa un módulo con `masaModuloKg = 2300.0`
- **THEN** el módulo MUST incumplir `ReqMasaMaximaModulo`, ya que no se garantiza que quepa en una plataforma con la capacidad mínima de `RLT1-07`.

#### Scenario: Coherencia entre texto y restriccion
- **WHEN** se inspecciona `ReqMasaMaximaModulo` en `Modelos/08_cargas_pago.sysml`
- **THEN** su `doc` MUST describir un límite máximo de masa del módulo, coherente con `require constraint { modulo.masaModuloKg <= 2000.0 }`, y MUST citar `RLT1-07` como origen derivado.

### Requirement: Trazabilidad de los modulos con las cargas de pago del pliego
El paquete `SubsistemaCargasPago` SHALL declarar en su `doc` de cabecera los identificadores `RGEN-28` y `RLT1-13`. Cada módulo SHALL citar en su `doc` su identificador de carga de pago y su Punto de Interfaz según el Anexo I §3.2.2.

#### Scenario: Correspondencia de modulos con CP y punto de interfaz
- **WHEN** se inspeccionan los `doc` de los módulos de `Modelos/08_cargas_pago.sysml`
- **THEN** `Modulo_ISTAR` MUST citar `CP-05` y el Punto de Interfaz 2, `Modulo_Logistico` MUST citar `CP-07` y el Punto de Interfaz 3, y `Modulo_MEDEVAC` MUST citar `CP-08` y el Punto de Interfaz 3, todos bajo `RLT1-13`.

#### Scenario: Cabecera sin identificadores ajenos al paquete
- **WHEN** se inspecciona el `doc` de `package SubsistemaCargasPago`
- **THEN** MUST citar `RGEN-28` y `RLT1-13`, y MUST NOT citar `RLT1-12` ni `RLT1-14` mientras el paquete no modele cargas de los Puntos de Interfaz 1 o 4.

### Requirement: Satisfaccion unica de ReqMasaMaximaModulo en CargaPagoModular
`CargaPagoModular` en `Modelos/08_cargas_pago.sysml` SHALL incluir formalmente `satisfy requirement : ReqMasaMaximaModulo;` en un único nivel jerárquico, preservando verbatim `ReqMasaMaximaModulo` sin repetir el `satisfy` en sus especializaciones ni en `SistemaUGV`.

#### Scenario: Satisfaccion unica verificada en el modelo
- **WHEN** se inspecciona `SubsistemaCargasPago::CargaPagoModular` y se buscan cláusulas `satisfy` de `ReqMasaMaximaModulo` en `Modelos/*.sysml`
- **THEN** `ReqMasaMaximaModulo` MUST aparecer satisfecho exactamente una vez dentro de `CargaPagoModular`.

### Requirement: Modelado caja negra fiel al pliego sin subpartes no exigidas
`SubsistemaCargasPago` (`Modelos/08_cargas_pago.sysml`) SHALL mantener una arquitectura minimalista de 4 bloques (`CargaPagoModular`, `Modulo_ISTAR`, `Modulo_Logistico`, `Modulo_MEDEVAC`) sin partes sin tipar ni subcomponentes internos no exigidos por el pliego, preservando los puertos de contorno `chassisMount`, `powerInput` y `dataBus`.

#### Scenario: Ausencia de partes sin tipar y compatibilidad con SistemaUGV
- **WHEN** se inspeccionan `CargaPagoModular` y sus tres especializaciones en `Modelos/08_cargas_pago.sysml`
- **THEN** MUST existir cero declaraciones `part` sin tipar, cero subcomponentes internos prematuros no exigidos por `RLT1-13`, y los puertos `chassisMount`, `powerInput` y `dataBus` MUST mantenerse intactos para `Modelos/09_sistema_ugv.sysml`.

### Requirement: Requisitos verificables de interfaz normalizada y punto de interfaz superior (RGEN-28 y RLT1-13)
`SubsistemaCargasPago` SHALL definir y satisfacer en `CargaPagoModular` dos requisitos verificables (sin `{ true }`): `ReqInterfazNormalizadaCargaPago` (`RGEN-28`) y `ReqCompatibilidadPuntoInterfazSuperior` (`RLT1-13`, PI-2/PI-3), conservando el carácter `[OPCIONAL]` de `CP-05`, `CP-07` y `CP-08` y sin citar `RLT1-12` ni `RLT1-14` en cabecera.

#### Scenario: Verificacion de RGEN-28 y RLT1-13 en la jerarquia de cargas de pago
- **WHEN** se inspeccionan `ReqInterfazNormalizadaCargaPago` y `ReqCompatibilidadPuntoInterfazSuperior` en `Modelos/08_cargas_pago.sysml`
- **THEN** `CargaPagoModular` MUST satisfacer ambos requisitos en un único nivel, `Modulo_ISTAR` MUST fijar `puntoInterfazAsignado = 2` e `identificadorCP = "CP-05"`, `Modulo_Logistico` MUST fijar `puntoInterfazAsignado = 3`, `identificadorCP = "CP-07"` y `potenciaNominalWatts = 0.0`, y `Modulo_MEDEVAC` MUST fijar `puntoInterfazAsignado = 3` e `identificadorCP = "CP-08"`.

### Requirement: Medidas de Eficacia (MoEs) cuantitativas por modulo de carga de pago
`CargaPagoModular`, `Modulo_ISTAR`, `Modulo_Logistico` y `Modulo_MEDEVAC` SHALL declarar atributos cuantitativos de ingeniería (MoEs) tipados con magnitudes de `TiposBase` (`Masa`, `Potencia`, `Tiempo`, `Longitud`), sin atribuir umbrales numéricos inventados al pliego oficial.

#### Scenario: MoEs declarados en CargaPagoModular y sus modulos
- **WHEN** se inspeccionan los atributos de `CargaPagoModular` y sus tres especializaciones
- **THEN** `CargaPagoModular` MUST exponer `masaModuloKg : Masa`, `potenciaNominalWatts : Potencia` y `tiempoIntercambioMin : Tiempo`, y cada especialización MUST exponer sus MoEs propios (`alturaMastilMaxM`, `alcanceReconocimientoKm` en ISTAR; `capacidadCargaUtilLogisticaKg`, `volumenUtilM3` en Logístico; `capacidadBajas`, `climatizacionActiva` en MEDEVAC).

### Requirement: Vista arquitectonica propia de SubsistemaCargasPago en 11_vistas.sysml
`Modelos/11_vistas.sysml` SHALL incorporar la vista propia `vistaEstructuraCargasPago` (`GeneralView`) con `expose SubsistemaCargasPago::*;`, sin modificar la cabecera ni las vistas previas.

#### Scenario: Declaracion y renderizado de vistaEstructuraCargasPago
- **WHEN** se valida el modelo completo con Spec42 (`spec42 check Modelos` y `spec42 diagram Modelos --view <vista>`)
- **THEN** `vistaEstructuraCargasPago` y las 17 vistas previas (18 en total) MUST renderizarse con 0 errores y 0 avisos.
