package SubsistemaEstacionesControl {
    doc /* Estaciones de control remoto tactico: PMP y Consola CPT (Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Parte Comun a Todas las Estaciones de Control (RGEN-09) ---
    part def SelectorModoDeteccion {
        doc /* Selector fisico/logico de conmutacion entre modo de deteccion NORMAL y SIGILOSO en todos los modos de operacion (RGEN-09) */
        attribute conmutacionNormalSigilosoActiva : Boolean;
        attribute operaEnTodosLosModos : Boolean;
        attribute tiempoConmutacionMs : Tiempo;
        port outComandoModoDeteccion : DataBusPort;
    }

    // --- Partes Internas de la Consola Portable de Teleoperacion CPT (3 bloques) ---
    part def MandosYPantallaCPT {
        doc /* Panel tactico integrado de la tablet CPT: joysticks/botones de conduccion y cargas utiles, y pantalla de video directo/UAV (Anexo I §1.3, ROPE-02, ROPE-03) */
        attribute controlDireccionAceleracionFrenado : Boolean;
        attribute controlFuncionesYCargasUtiles : Boolean;
        attribute soportaVideoUAVApoyo : Boolean;
        attribute potenciaConsumoWatts : Potencia;
        attribute masaKg : Masa;
        port outComandos : DataBusPort;
        port inVideo : DataBusPort;
    }

    part def RadioEnlaceLOSCPT {
        doc /* Transceptor de radiofrecuencia tactico LOS para teleoperacion cercana y ordenes de modo sigiloso (Anexo I §1.3, ROPE-03, RGEN-09) */
        attribute alcanceEnlaceLOSMetros : Longitud;
        attribute latenciaTeleoperacionMs : Tiempo;
        attribute potenciaConsumoWatts : Potencia;
        attribute masaKg : Masa;
        port inComandos : DataBusPort;
        port inModoDeteccion : DataBusPort;
        port outVideo : DataBusPort;
        port rfPort : RFPort;
    }

    // --- Partes Internas del Puesto de Mando Portable PMP ---
    part def EstacionTrabajoRugerizada {
        doc /* Estacion de trabajo rugerizada y transportable en maletas/baules para alojamiento del software C2 y gestion de interfaces (Anexo I §1.3, RPdO-01, RPdO-05) */
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute transportableEnBaulRugerizado : Boolean;
        attribute embarcableEnVehiculoShelter : Boolean;
        attribute gradoProteccionIP : String;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;
    }

    part def InterfazGraficaLinux {
        doc /* Estacion de software C2 para planificacion de mision en modo Fuera de Linea, teleoperacion y supervision autonoma con 3 interfaces independientes: conduccion, mision y carga util (ROPE-01, ROPE-02, RPdO-01, RPdO-06) */
        attribute numInterfacesIndependientes : Integer;
        attribute conduccionYMisionUnOperador : Boolean;
        attribute soportaPlanificacionFueraDeLinea : Boolean;
        attribute soportaControlTeleoperado : Boolean;
        attribute soportaSupervisionAutonoma : Boolean;
        port hostBus : DataBusPort;
        port outMandoC2 : DataBusPort;
    }

    part def PantallaTactilMision {
        doc /* Monitores tactiles de consciencia situacional 360 grados diurno/nocturno/termico con seleccion de video del UGV y del UAV de Apoyo (ROPE-03, RPdO-03, RPdO-07) */
        attribute soportaVideoUAVApoyo : Boolean;
        attribute seleccionFlexibleImagenes : Boolean;
        attribute potenciaConsumoWatts : Potencia;
        attribute masaKg : Masa;
        port powerInput : ElectricalPowerPort;
        port inVideo360 : DataBusPort;
    }

    part def TerminalRadioBLOSPMP {
        doc /* Terminal radio tactico BLOS para mando C2, teleoperacion remota, video 360/UAV y ordenes de deteccion NORMAL/SIGILOSO (Anexo I §1.3, ROPE-03, RGEN-09, RCOM-02) */
        attribute alcanceEnlaceBLOSKm : Longitud;
        attribute latenciaTeleoperacionMs : Tiempo;
        attribute potenciaConsumoWatts : Potencia;
        attribute masaKg : Masa;
        port powerInput : ElectricalPowerPort;
        port inMandoC2 : DataBusPort;
        port inModoDeteccion : DataBusPort;
        port outVideo360 : DataBusPort;
        port rfPort : RFPort;
    }

    part def PergolaYAuxiliaresDespliegue {
        doc /* Pergola, mesas, sillas y baules rugerizados de transporte para despliegue en campo de los operadores del PMP (Anexo I §1.3, RPdO-05) */
        attribute masaKg : Masa;
        attribute tiempoDespliegueMin : Tiempo;
        attribute incluyePergolaMesasSillas : Boolean;
    }

    part def GrupoGeneradorAuxiliar {
        doc /* Subsistema auxiliar de alimentacion electrica autonoma del Puesto de Mando Portable (Anexo I §1.3) */
        attribute masaKg : Masa;
        attribute potenciaNominalWatts : Potencia;
        attribute autonomiaGeneradorHoras : Tiempo;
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
        doc /* Supervision tactica remota fuera de linea de vista (BLOS) con GUI Linux, 3 interfaces independientes y auxiliares de despliegue (Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */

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

        // Subpartes tipadas del PMP
        part estacionTrabajoRugerizada : EstacionTrabajoRugerizada;
        part pantallaTactilMision : PantallaTactilMision;
        part interfazGraficaLinux : InterfazGraficaLinux;
        part selectorModoDeteccionSigiloso : SelectorModoDeteccion; // Conmutacion modo deteccion NORMAL / SIGILOSO (RGEN-09)
        part terminalRadioBLOS : TerminalRadioBLOSPMP;
        part pergolaYAuxiliares : PergolaYAuxiliaresDespliegue;
        part grupoGeneradorAuxiliar : GrupoGeneradorAuxiliar;

        // Puerto externo hacia SistemaComunicacionesEmbarcado (09_sistema_ugv.sysml)
        port rfPortBLOS : RFPort;

        // Conexiones internas del PMP (mando C2, modo sigiloso, video, RF, bus y alimentacion)
        connection c_pmp_c2 connect interfazGraficaLinux.outMandoC2 to terminalRadioBLOS.inMandoC2;
        connection c_pmp_modo_sigiloso connect selectorModoDeteccionSigiloso.outComandoModoDeteccion to terminalRadioBLOS.inModoDeteccion;
        connection c_pmp_video connect terminalRadioBLOS.outVideo360 to pantallaTactilMision.inVideo360;
        connection c_pmp_rf connect terminalRadioBLOS.rfPort to rfPortBLOS;
        connection c_pmp_bus_host connect estacionTrabajoRugerizada.dataBus to interfazGraficaLinux.hostBus;
        connection c_pmp_pwr_estacion connect grupoGeneradorAuxiliar.powerOutput to estacionTrabajoRugerizada.powerInput;
        connection c_pmp_pwr_pantalla connect grupoGeneradorAuxiliar.powerOutput to pantallaTactilMision.powerInput;
        connection c_pmp_pwr_radio connect grupoGeneradorAuxiliar.powerOutput to terminalRadioBLOS.powerInput;

        // Satisfaccion formal unica de requisitos del PMP
        satisfy requirement : ReqSupervisionYModosPMP;
        satisfy requirement : ReqTeleoperacionYVideoUAVPMP;
        satisfy requirement : ReqPortabilidadYArquitecturaPMP;
        satisfy requirement : ReqConmutacionModoDeteccionPMP;
    }

    // --- Consola Portable de Teleoperacion (CPT) ---
    part def ConsolaPortableCPT {
        doc /* Consola Portable de Teleoperacion (dispositivo tipo tablet con joystick y botones) para teleoperacion cercana LOS independiente del PMP (Anexo I §1.3, ROPE-02, ROPE-03, RGEN-09) */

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

        // Subpartes tipadas de la CPT (arquitectura compacta de 3 bloques)
        part mandosYPantalla : MandosYPantallaCPT;
        part selectorModoDeteccionSigiloso : SelectorModoDeteccion; // Conmutacion modo deteccion NORMAL / SIGILOSO (RGEN-09)
        part radioEnlaceLOS : RadioEnlaceLOSCPT;

        // Puerto externo hacia SistemaComunicacionesEmbarcado (09_sistema_ugv.sysml)
        port rfPortLOS : RFPort;

        // Conexiones internas de la CPT (mandos, modo sigiloso, video y RF)
        connection c_cpt_mando connect mandosYPantalla.outComandos to radioEnlaceLOS.inComandos;
        connection c_cpt_modo_sigiloso connect selectorModoDeteccionSigiloso.outComandoModoDeteccion to radioEnlaceLOS.inModoDeteccion;
        connection c_cpt_video connect radioEnlaceLOS.outVideo to mandosYPantalla.inVideo;
        connection c_cpt_rf connect radioEnlaceLOS.rfPort to rfPortLOS;

        // Satisfaccion formal unica de requisitos de la CPT
        satisfy requirement : ReqTeleoperacionYVideoUAVCPT;
        satisfy requirement : ReqConmutacionModoDeteccionCPT;
    }
}
