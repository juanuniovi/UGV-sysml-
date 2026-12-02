## ADDED Requirements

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
