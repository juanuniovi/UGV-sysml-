package SubsistemaTrenRodaje {
    doc /* Tren de rodaje a ruedas independientes, suspension regulable y servodireccion (RLT1-01..05) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Subcomponentes del Tren de Rodaje ---

    part def RuedaTraccionIndependiente {
        doc /* Conjunto de rueda todoterreno con motor electrico de traccion directa e independiente por rueda (RLT1-01, RLT1-04) */
        attribute diametroLlantaPulgadas : Longitud;
        attribute parNominalNm : Real;
        attribute potenciaMotorKW : Potencia;
        attribute masaKg : Masa;

        port anclajeSuspension : MechanicalMountPort;
        port interfazDireccion : MechanicalMountPort;
        port interfazFrenado : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port potenciaRegenerativa : ElectricalPowerPort;
        port controlBus : DataBusPort;
    }

    part def SuspensionNeumaticaRegulable {
        doc /* Sistema de suspension neumatica independiente por brazo de rueda, regulable en altura y retractil para transporte en bodega (RLT1-05) */
        attribute alturaDespejeMinimaMm : Longitud;
        attribute alturaDespejeMaximaMm : Longitud;
        attribute esRetractilTransporte : Boolean;
        attribute masaKg : Masa;

        port anclajeChasis : MechanicalMountPort;
        port soporteRueda : MechanicalMountPort;
        port controlBus : DataBusPort;
    }

    part def ServodireccionMultieje {
        doc /* Servodireccion electromecanica multieje con capacidad de giro pivotante sobre su propio centro para alta maniobrabilidad (RLT1-03) */
        attribute anguloMaximoGiroGrados : Real;
        attribute capacidadGiroCeroPivotante : Boolean;
        attribute masaKg : Masa;

        port actuacionDireccion : MechanicalMountPort;
        port controlBus : DataBusPort;
    }

    part def SistemaFrenadoServicio {
        doc /* Sistema de frenado electrohidraulico de servicio con regeneracion electrica y bloqueo de estacionamiento redundante */
        attribute presionFrenadoBar : Real;
        attribute potenciaRegeneracionMaxKW : Potencia;
        attribute masaKg : Masa;

        port actuacionFreno : MechanicalMountPort;
        port enlaceRegenerativo : ElectricalPowerPort;
        port controlBus : DataBusPort;
    }

    // --- Flujo Funcional de Fase 2 (alineado con Problema::Func_DesplazarseTodoterreno) ---

    action def DesplazarseTodoterreno {
        doc /* Flujo funcional de movilidad todoterreno: impulsar cada rueda de forma independiente, regular altura de suspension, gobernar la servodireccion multieje y aplicar frenado con regeneracion (RLT1-01..05) */
        action impulsarRuedasIndependientes;
        action regularAlturaSuspension;
        action gobernarServodireccion;
        action aplicarFrenadoYRegeneracion;
    }

    // --- Requisitos Trazables del Pliego Oficial (CDTI Anexo I §3.2.1) ---

    requirement def ReqTraccionRuedas {
        subject rodaje : TrenRodajeRuedas;
        doc /* El Sistema UGV a desarrollar se basara en un tren con traccion de ruedas para alcanzar mayores velocidades en terrenos llanos y consolidados (RLT1-01). */
        require constraint { rodaje.esTraccionRuedas and rodaje.numeroRuedas >= 4 }
    }

    requirement def ReqConfiguracionMultirrueda {
        subject rodaje : TrenRodajeRuedas;
        doc /* El tren de traccion basado en ruedas podra ser 4x4, 6x6 u 8x8, contando con elevadas capacidades de movilidad off-road (RLT1-02). */
        require constraint { rodaje.numeroRuedas >= 4 and rodaje.numeroRuedas <= 8 }
    }

    requirement def ReqPrestacionesMovilidad {
        subject rodaje : TrenRodajeRuedas;
        doc /* Movilidad todoterreno: velocidad en carretera >= 75 km/h, campo a traves >= 50 km/h, pendiente frontal >= 60 %, lateral >= 30 % y obstaculo vertical >= 30 cm, siendo deseable 40 cm (RLT1-03.a..e). */
        require constraint {
            rodaje.velocidadCarreteraKmh >= 75.0 and
            rodaje.velocidadCampoTravesKmh >= 50.0 and
            rodaje.pendienteFrontalPct >= 60.0 and
            rodaje.pendienteLateralPct >= 30.0 and
            rodaje.obstaculoVerticalCm >= 30.0
        }
    }

    requirement def ReqTraccionIndependienteRueda {
        subject rueda : RuedaTraccionIndependiente;
        doc /* Se debera implementar traccion directa e independiente en cada rueda (RLT1-04). */
        require constraint { rueda.parNominalNm > 0.0 }
    }

    requirement def ReqSuspensionRegulableRetractil {
        subject suspension : SuspensionNeumaticaRegulable;
        doc /* Se debera implementar un sistema de suspension neumatica retractil y regulable, independiente en cada brazo de cada rueda con altura >= 350 mm (RLT1-05). */
        require constraint { suspension.alturaDespejeMaximaMm >= 350.0 and suspension.esRetractilTransporte == true }
    }

    // --- Subsistema de Tren de Rodaje Principal ---

    part def TrenRodajeRuedas {
        doc /* Ensamblaje integral del tren de rodaje multirrueda con traccion independiente por rueda (RLT1-01..05) */

        // Medidas de Efectividad (MoEs) y atributos fisicos de movilidad
        attribute esTraccionRuedas : Boolean;
        attribute numeroRuedas : Integer;
        attribute alturaLibreSueloMm : Longitud;
        attribute masaTotalKg : Masa;
        attribute velocidadCarreteraKmh : Velocidad;
        attribute velocidadCampoTravesKmh : Velocidad;
        attribute pendienteFrontalPct : Porcentaje;
        attribute pendienteLateralPct : Porcentaje;
        attribute obstaculoVerticalCm : Longitud;

        // Subsistemas de rodaje integrados (RLT1-02: 4x4, 6x6 u 8x8)
        part ruedas : RuedaTraccionIndependiente[4..8];
        part suspensionNeumatica : SuspensionNeumaticaRegulable;
        part servodireccion : ServodireccionMultieje;
        part sistemaFrenadoServicio : SistemaFrenadoServicio;

        // Puertos de interfaz estandar del SoI (compatibles con 09_sistema_ugv.sysml)
        port chassisMount : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port controlBus : DataBusPort;

        // Conexiones internas entre los subcomponentes del tren de rodaje (IBD)
        connection c_suspension_ruedas connect suspensionNeumatica.soporteRueda to ruedas.anclajeSuspension;
        connection c_direccion_ruedas connect servodireccion.actuacionDireccion to ruedas.interfazDireccion;
        connection c_freno_ruedas connect sistemaFrenadoServicio.actuacionFreno to ruedas.interfazFrenado;
        connection c_freno_regen_ruedas connect sistemaFrenadoServicio.enlaceRegenerativo to ruedas.potenciaRegenerativa;

        // Conexiones hacia los puertos de contorno del tren de rodaje
        connection c_rodaje_chasis connect chassisMount to suspensionNeumatica.anclajeChasis;
        connection c_rodaje_potencia connect powerInput to ruedas.powerInput;
        connection c_ctrl_ruedas connect controlBus to ruedas.controlBus;
        connection c_ctrl_suspension connect controlBus to suspensionNeumatica.controlBus;
        connection c_ctrl_direccion connect controlBus to servodireccion.controlBus;
        connection c_ctrl_freno connect controlBus to sistemaFrenadoServicio.controlBus;

        // Asignacion funcional de Fase 2
        perform action desplazarse : DesplazarseTodoterreno;

        // Relaciones de satisfaccion unica de requisitos trazables
        satisfy requirement : ReqTraccionRuedas;
        satisfy requirement : ReqConfiguracionMultirrueda;
        satisfy requirement : ReqPrestacionesMovilidad;
        satisfy requirement : ReqTraccionIndependienteRueda by ruedas;
        satisfy requirement : ReqSuspensionRegulableRetractil by suspensionNeumatica;
    }
}
