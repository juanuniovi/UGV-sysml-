package SubsistemaEstacionesControl {
    doc /* Estaciones de control remoto tactico: PMP y Consola CPT (Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Bloques Internos del Puesto de Mando Portable PMP (minimo literal Anexo I §1.3) ---
    part def PuestoOperacionPMP {
        doc /* Puesto de operacion rugerizado para UGV y UxV asociados: planificacion offline, 3 interfaces independientes (conduccion, mision y carga util), seleccion de video 360/UAV y conmutacion NORMAL/SIGILOSO (Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute numInterfacesIndependientes : Integer = 3;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;
    }

    part def EnlaceRadioBLOSPMP {
        doc /* Subsistema auxiliar de comunicaciones tacticas BLOS para mando C2, conmutacion NORMAL/SIGILOSO y retorno de video 360/UAV (Anexo I §1.3, RCOM-02, RGEN-09) */
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceEnlaceBLOSKm : Longitud;
        attribute latenciaTeleoperacionMs : Tiempo;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;
        port rfPort : RFPort;
    }

    part def AuxiliaresDesplieguePMP {
        doc /* Subsistemas auxiliares de alimentacion electrica autonoma, pergola, mesas, sillas y baules rugerizados de transporte (Anexo I §1.3, RPdO-05) */
        attribute masaKg : Masa;
        attribute potenciaNominalWatts : Potencia;
        attribute autonomiaGeneradorHoras : Tiempo;
        attribute tiempoDespliegueMin : Tiempo;
        port powerOutput : ElectricalPowerPort;
    }

    // --- Requisitos Contractuales Trazables del Pliego Oficial ---
    requirement def ReqSupervisionYModosPMP {
        subject pmp : PuestoMandoPortable;
        doc /* El Puesto de Mando Portable permitira planificar misiones en modo FUERA DE LINEA y gobernar el UGV a distancia tanto en modo TELEOPERADO como mediante supervision de navegacion en modo AUTONOMO (ROPE-01, RPdO-01). */
        require constraint {
            pmp.soportaPlanificacionFueraDeLinea and
            pmp.soportaControlTeleoperado and
            pmp.soportaSupervisionAutonoma
        }
    }

    requirement def ReqTeleoperacionYVideoUAVPMP {
        subject pmp : PuestoMandoPortable;
        doc /* Desde el Puesto de Mando Portable en modo TELEOPERADO el operador podra controlar direccion, aceleracion, frenado, funciones del vehiculo y cargas utiles, seleccionando y visualizando imagenes del UGV y del UAV de Apoyo (ROPE-02, ROPE-03, RPdO-07). */
        require constraint {
            pmp.soportaControlDirectoYCargas and
            pmp.visualizaVideoUAVApoyo and
            pmp.seleccionFlexibleImagenes
        }
    }

    requirement def ReqPortabilidadYArquitecturaPMP {
        subject pmp : PuestoMandoPortable;
        doc /* El Puesto de Mando Portable sera movil y embarcable en vehiculo/shelter, transportable en maletas/baules rugerizados con pergola, mesas y sillas, y dispondra de 3 interfaces independientes (conduccion, mision y carga util) con conduccion y mision operadas por un mismo individuo (Anexo I §1.3, RPdO-01, RPdO-05, RPdO-06). */
        require constraint {
            pmp.embarcableEnVehiculoShelter and
            pmp.transportableEnBaulRugerizado and
            pmp.numInterfacesIndependientes == 3 and
            pmp.conduccionYMisionUnOperador and
            pmp.incluyePergolaMesasSillas
        }
    }

    requirement def ReqConmutacionModoDeteccionPMP {
        subject pmp : PuestoMandoPortable;
        doc /* El cambio entre los modos de deteccion de obstaculos NORMAL y SIGILOSO podra realizarse desde el Puesto de Mando Portable y actuara en cualquiera de los Modos de Operacion del UGV (RGEN-09). */
        require constraint {
            pmp.conmutacionNormalSigilosoActiva and
            pmp.conmutacionEnTodosLosModos
        }
    }

    requirement def ReqTeleoperacionYVideoUAVCPT {
        subject cpt : ConsolaPortableCPT;
        doc /* El Dispositivo de Telemando Portable permitira la teleoperacion cercana de forma independiente al Puesto de Mando, gobernando vehiculo y cargas utiles con apoyo de imagenes del UAV de Apoyo en pantalla (Anexo I §1.3, ROPE-02, ROPE-03). */
        require constraint {
            cpt.operacionIndependientePMP and
            cpt.soportaControlDirectoYCargas and
            cpt.visualizaVideoUAVApoyo
        }
    }

    requirement def ReqConmutacionModoDeteccionCPT {
        subject cpt : ConsolaPortableCPT;
        doc /* El cambio entre los modos de deteccion de obstaculos NORMAL y SIGILOSO podra realizarse desde la Consola Portable de Teleoperacion (CPT) y actuara en cualquiera de los Modos de Operacion del UGV (RGEN-09). */
        require constraint {
            cpt.conmutacionNormalSigilosoActiva and
            cpt.conmutacionEnTodosLosModos
        }
    }

    // --- Puesto de Mando Portable (PMP) ---
    part def PuestoMandoPortable {
        doc /* Puesto de Mando Portable fuera de linea de vista (BLOS) con 3 bloques literales del Anexo I §1.3: puesto de operacion, comunicaciones BLOS y auxiliares de despliegue (ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */

        // Medidas de Eficacia (MoEs) de operacion remota del PMP
        attribute masaTotalPMPKg : Masa;
        attribute potenciaConsumoTotalWatts : Potencia;
        attribute tiempoDesplieguePMPMin : Tiempo;
        attribute autonomiaElectricaPMPHoras : Tiempo;
        attribute alcanceOperacionBLOSKm : Longitud;
        attribute latenciaMandoVideoMs : Tiempo;

        // Atributos verificables trazables al pliego
        attribute soportaPlanificacionFueraDeLinea : Boolean;
        attribute soportaControlTeleoperado : Boolean;
        attribute soportaSupervisionAutonoma : Boolean;
        attribute soportaControlDirectoYCargas : Boolean;
        attribute visualizaVideoUAVApoyo : Boolean;
        attribute seleccionFlexibleImagenes : Boolean;
        attribute embarcableEnVehiculoShelter : Boolean;
        attribute transportableEnBaulRugerizado : Boolean;
        attribute numInterfacesIndependientes : Integer = 3;
        attribute conduccionYMisionUnOperador : Boolean;
        attribute incluyePergolaMesasSillas : Boolean;
        attribute conmutacionNormalSigilosoActiva : Boolean;
        attribute conmutacionEnTodosLosModos : Boolean;

        // 3 bloques internos literales del Anexo I §1.3
        part puestoOperacion : PuestoOperacionPMP;
        part enlaceRadioBLOS : EnlaceRadioBLOSPMP;
        part auxiliaresDespliegue : AuxiliaresDesplieguePMP;

        // Puerto externo hacia SistemaComunicacionesEmbarcado (09_sistema_ugv.sysml)
        port rfPortBLOS : RFPort;

        // 4 conexiones internas reales del PMP (datos C2/video/RGEN-09, RF BLOS y alimentacion)
        connection c_pmp_datos connect puestoOperacion.dataBus to enlaceRadioBLOS.dataBus;
        connection c_pmp_rf connect enlaceRadioBLOS.rfPort to rfPortBLOS;
        connection c_pmp_pwr_puesto connect auxiliaresDespliegue.powerOutput to puestoOperacion.powerInput;
        connection c_pmp_pwr_radio connect auxiliaresDespliegue.powerOutput to enlaceRadioBLOS.powerInput;

        // Satisfaccion formal unica de requisitos del PMP
        satisfy requirement : ReqSupervisionYModosPMP;
        satisfy requirement : ReqTeleoperacionYVideoUAVPMP;
        satisfy requirement : ReqPortabilidadYArquitecturaPMP;
        satisfy requirement : ReqConmutacionModoDeteccionPMP;
    }

    // --- Consola Portable de Teleoperacion (CPT) ---
    part def ConsolaPortableCPT {
        doc /* Consola Portable de Teleoperacion (dispositivo tipo tablet con joystick y botones) modelada como caja negra para teleoperacion cercana LOS independiente del PMP y conmutacion NORMAL/SIGILOSO (Anexo I §1.3, ROPE-02, ROPE-03, RGEN-09) */

        // Medidas de Eficacia (MoEs) de operacion remota de la CPT
        attribute masaTotalCPTKg : Masa;
        attribute potenciaConsumoTotalWatts : Potencia;
        attribute autonomiaBateriaCPTHoras : Tiempo;
        attribute alcanceOperacionLOSMetros : Longitud;
        attribute latenciaMandoVideoMs : Tiempo;
        attribute gradoProteccionIP : String;

        // Atributos verificables trazables al pliego
        attribute operacionIndependientePMP : Boolean;
        attribute soportaControlDirectoYCargas : Boolean;
        attribute visualizaVideoUAVApoyo : Boolean;
        attribute conmutacionNormalSigilosoActiva : Boolean;
        attribute conmutacionEnTodosLosModos : Boolean;

        // Puerto externo hacia SistemaComunicacionesEmbarcado (09_sistema_ugv.sysml)
        port rfPortLOS : RFPort;

        // Satisfaccion formal unica de requisitos de la CPT
        satisfy requirement : ReqTeleoperacionYVideoUAVCPT;
        satisfy requirement : ReqConmutacionModoDeteccionCPT;
    }
}
