# Tasks

## 1. MoEs del Subsistema 4.1 Control (`Modelos/04_1_control.sysml`)

- [x] 1.1 Añadir `masaTotalKg : Masa` y `potenciaConsumoWatts : Potencia` en `SistemaControl`, y verificar mediante lectura del archivo que se preservan todos los puertos, conexiones y requisitos existentes (`RGEN-09`, `RGEN-17`, `ROPE-01`, `ROPE-05`).
- [x] 1.2 Añadir `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `frecuenciaPlanificacionHz : Real` y `tiempoRespuestaWatchdogMs : Real` en `ComputadorAutonomia`, verificando coherencia de tipos con `TiposBase` y `ScalarValues`.
- [x] 1.3 Añadir `masaKg : Masa`, `tiempoReaccionFrenadoMs : Real` y `tasaDesaceleracionMaxMs2 : Real` en `ModuloFrenadoSeguridad`, verificando que no se alteran sus puertos ni atributos previos.

## 2. MoEs del Subsistema 4.2 Navegación (`Modelos/04_2_navegacion.sysml`)

- [x] 2.1 Añadir `masaTotalKg : Masa` y `potenciaConsumoWatts : Potencia` en `SistemaNavegacion`, preservando la composición interna (`camaras`, `sensores`, `moduloDeteccionEvasion`, `odometriaVisualInercialVIO`) y las relaciones `satisfy` vigentes.
- [x] 2.2 Añadir MoEs a los sensores radiantes (`SensorLidar` y `SensorRadar`: `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `alcanceDeteccionMetros : Longitud`, y `frecuenciaMuestreoHz : Real` en `SensorLidar`) y verificar sintaxis SysML v2.
- [x] 2.3 Añadir MoEs a las cámaras (`CamarasOpticas360`, `CamaraLateralImplementos`, `CamaraTermicaNocturna`: `masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `anguloCoberturaDeg : Real = 360.0` y `alcanceProfundidadMetros : Longitud` en `CamarasOpticas360`, y `alcanceDeteccionMetros : Longitud` en `CamaraTermicaNocturna`).
- [x] 2.4 Añadir MoEs a `OdometriaVisualInercialVIO` (`masaKg : Masa`, `potenciaConsumoWatts : Potencia`, `derivaPosicionPorcentaje : Real`, `frecuenciaActualizacionHz : Real`) y a `ModuloDeteccionEvasion` (`latenciaFusionMs : Real`, `margenSeguridadObstaculoMetros : Longitud`), verificando trazabilidad con `RNAV-01` y `ROPE-06`.

## 3. MoEs del Subsistema 4.3 Iluminación (`Modelos/04_3_iluminacion.sysml`)

- [x] 3.1 Añadir `masaTotalKg : Masa`, `flujoLuminosoLumenes : Real`, `rangoRegulacionMinPorcentaje : Real = 0.0` y `rangoRegulacionMaxPorcentaje : Real = 100.0` en `SistemaIluminacion`, verificando coherencia con `anguloCoberturaDeg`, `potenciaConsumoWatts`, `alcanceEfectivoMetros` y la satisfacción única de `RGEN-20`.

## 4. Verificación e integración en el modelo

- [x] 4.1 Comprobar que ningún requisito contractual (`RGEN-09`, `RGEN-17`, `RGEN-20`, `RGEN-22`, `RNAV-01`, `ROPE-01`, `ROPE-05`, `ROPE-06`) ha sido modificado ni duplicado en `satisfy`.
- [ ] 4.2 Validar la sintaxis completa del modelo y el renderizado de vistas con Spec42 (`spec42 check Modelos`, `vistaEstructuraNavegacionControl`, `vistaConexionesNavegacionControl`, `vistaRequisitos` y vistas de plataforma); **pendiente**: `spec42` no está disponible en el `PATH` ni en `.vscode/extensions` de este entorno.

## Workflow follow-up

- Archivar el cambio (`opsx-archive`) una vez completadas y verificadas todas las tareas.
