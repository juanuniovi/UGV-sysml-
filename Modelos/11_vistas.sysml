package VistasUGV {
    doc /* Definición de vistas y diagramas arquitectónicos del Sistema UGV Pesado Dual */
    private import StandardViewDefinitions::*;
    private import ScalarValues::*;
    private import TiposBase::*;
    private import SubsistemaBarcaza::*;
    private import SubsistemaTrenRodaje::*;
    private import SubsistemaPlantaMotriz::*;
    private import SubsistemaControl::*;
    private import SubsistemaNavegacion::*;
    private import SubsistemaComunicaciones::*;
    private import SubsistemaEstacionesControl::*;
    private import SubsistemaUAVCenital::*;
    private import SubsistemaCargasPago::*;
    private import SubsistemaIluminacion::*;
    private import SistemaUGV::*;
    private import ComportamientoUGV::*;


    // Vista 2: Estructura interna de la Plataforma Vehículo UGV (equivalente a BDD)
    view vistaEstructuraPlataforma : GeneralView {
        doc /* Muestra la descomposición interna de la plataforma terrestre (Barcaza, Rodaje, Planta Motriz, GNC y Comunicaciones) */
        expose PlataformaUGV;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 3: Interconexiones del Sistema de Interés Completo - SoI (equivalente a IBD)
    view vistaConexionesSoI : InterconnectionView {
        doc /* Muestra los enlaces RF tácticos, acople de cargas de pago y conexiones del UAV cenital con el vehículo */
        expose SistemaUGV::SistemaUGVPesadoDual::puestoMando;
        expose SistemaUGV::SistemaUGVPesadoDual::consolaCPT;
        expose SistemaUGV::SistemaUGVPesadoDual::uavCenital;
        expose SistemaUGV::SistemaUGVPesadoDual::cargaPagoMision;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::plantaMotriz;
        expose SistemaUGV::PlataformaUGV::barcaza;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_blos;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_los;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_uav;
        expose SistemaUGV::SistemaUGVPesadoDual::c_payload_mount;
        expose SistemaUGV::SistemaUGVPesadoDual::c_payload_power;
        expose SistemaUGV::SistemaUGVPesadoDual::c_payload_data;
        expose SistemaUGV::SistemaUGVPesadoDual::c_uav_landing;
        expose SistemaUGV::SistemaUGVPesadoDual::c_uav_power;
    }

    // Vista 4: Interconexiones internas de la Plataforma Vehículo UGV (equivalente a IBD)
    view vistaConexionesPlataforma : InterconnectionView {
        doc /* Muestra las conexiones mecánicas sobre barcaza, distribución eléctrica y buses de datos internos del vehículo */
        expose SistemaUGV::PlataformaUGV::barcaza;
        expose SistemaUGV::PlataformaUGV::rodaje;
        expose SistemaUGV::PlataformaUGV::plantaMotriz;
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::navegacion;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::iluminacion;
        expose SistemaUGV::PlataformaUGV::c_barcaza_rodaje;
        expose SistemaUGV::PlataformaUGV::c_barcaza_powertrain;
        expose SistemaUGV::PlataformaUGV::c_barcaza_control;
        expose SistemaUGV::PlataformaUGV::c_barcaza_navegacion;
        expose SistemaUGV::PlataformaUGV::c_power_traction;
        expose SistemaUGV::PlataformaUGV::c_power_control;
        expose SistemaUGV::PlataformaUGV::c_power_navegacion;
        expose SistemaUGV::PlataformaUGV::c_power_comms;
        expose SistemaUGV::PlataformaUGV::c_power_iluminacion;
        expose SistemaUGV::PlataformaUGV::c_bus_comms_control;
        expose SistemaUGV::PlataformaUGV::c_drive_by_wire;
        expose SistemaUGV::PlataformaUGV::c_pms_control;
        expose SistemaUGV::PlataformaUGV::c_control_iluminacion;
        expose SistemaUGV::PlataformaUGV::c_nav_obstaculos_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_vio_ctrl;
        expose SistemaUGV::PlataformaUGV::c_comms_modo_nav;
        expose SistemaUGV::PlataformaUGV::c_comms_frenado_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_video_comms;
        expose SistemaUGV::PlataformaUGV::c_nav_rodaje_comms;
    }

    // Vista 5: Requisitos recopilados automáticamente de todos los paquetes del UGV
    // Nota: Si en el futuro se crea un paquete nuevo, añadir aquí 'expose NuevoPaquete::*;'
    view vistaRequisitos : GeneralView {
        doc /* Recopila automáticamente cualquier requisito definido en los paquetes de subsistemas y sistema del UGV */
        expose SubsistemaBarcaza::*;
        expose SubsistemaTrenRodaje::*;
        expose SubsistemaPlantaMotriz::*;
        expose SubsistemaControl::*;
        expose SubsistemaNavegacion::*;
        expose SubsistemaComunicaciones::*;
        expose SubsistemaEstacionesControl::*;
        expose SubsistemaUAVCenital::*;
        expose SubsistemaCargasPago::*;
        expose SubsistemaIluminacion::*;
        expose SistemaUGV::*;
        filter @SysML::RequirementDefinition
            or @SysML::RequirementUsage
            or @SysML::SatisfyRequirementUsage;
    }

    // Vista 6: Máquina de estados de los modos operacionales del UGV (equivalente a STM)
    view vistaModosOperacion : StateTransitionView {
        doc /* Muestra los estados operativos de misión del UGV (Apagado, Teleoperado, Autónomo, Sigiloso y Degradado) y sus transiciones */
        expose ComportamientoUGV::ModosOperacionUGVStateMachine;
    }

    // Vista 7: Estructura conjunta de los Subsistemas 4.1 Control y 4.2 Navegación (equivalente a BDD)
    view vistaEstructuraNavegacionControl : GeneralView {
        doc /* Muestra conjuntamente las dos partes (control y navegacion) con sus bloques internos (computador de autonomía y sus tres subsistemas ROS 2, frenado, subpartes camaras y sensores con LiDAR, radar, transductores de rodaje, cámaras 360 con profundidad, cámaras laterales y térmica de puntos calientes, detección/evasión y odometría VIO), subsistema de iluminacion 360, sus puertos y conexiones (RGEN-09, RNAV-01, ROPE-05, ROPE-06, RGEN-17, RGEN-20, RGEN-22) */
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::navegacion;
        expose SistemaUGV::PlataformaUGV::iluminacion;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::c_nav_obstaculos_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_vio_ctrl;
        expose SistemaUGV::PlataformaUGV::c_comms_modo_nav;
        expose SistemaUGV::PlataformaUGV::c_comms_frenado_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_video_comms;
        expose SistemaUGV::PlataformaUGV::c_nav_rodaje_comms;
        expose SistemaUGV::PlataformaUGV::c_bus_comms_control;
        expose SistemaUGV::PlataformaUGV::c_control_iluminacion;
        filter @SysML::PartUsage or @SysML::PortUsage
            or @SysML::ConnectionUsage or @SysML::BindingConnectorAsUsage;
    }

    // Vista 8: Interconexiones conjuntas de los Subsistemas 4.1 Control y 4.2 Navegación (equivalente a IBD)
    view vistaConexionesNavegacionControl : InterconnectionView {
        doc /* Muestra conjuntamente las partes de control, navegacion e iluminacion, el interior de computadorAutonomia y de las subpartes camaras y sensores, sus puertos y las conexiones tanto internas como con Comunicaciones y entre Navegación y Control (RGEN-09, RNAV-01, RGEN-17, RGEN-20, RGEN-22) */
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::navegacion;
        expose SistemaUGV::PlataformaUGV::iluminacion;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::c_nav_obstaculos_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_vio_ctrl;
        expose SistemaUGV::PlataformaUGV::c_comms_modo_nav;
        expose SistemaUGV::PlataformaUGV::c_comms_frenado_ctrl;
        expose SistemaUGV::PlataformaUGV::c_nav_video_comms;
        expose SistemaUGV::PlataformaUGV::c_nav_rodaje_comms;
        expose SistemaUGV::PlataformaUGV::c_bus_comms_control;
        expose SistemaUGV::PlataformaUGV::c_control_iluminacion;
    }

    // Vista 9: Interconexiones completas del Sistema de Comunicaciones (equivalente a IBD de extremo a extremo)
    view vistaConexionesComunicaciones : InterconnectionView {
        doc /* Muestra la topología completa de comunicaciones entre las estaciones externas (Puesto de Mando PMP, Consola CPT, UAV Cenital) y el UGV, con sus enlaces de RF, cámaras de navegación y computador/frenado de control (RCOM-01..03, RSW-06, RGEN-09, RGEN-17, RGEN-20) */
        expose SistemaUGV::SistemaUGVPesadoDual::puestoMando;
        expose SistemaUGV::SistemaUGVPesadoDual::consolaCPT;
        expose SistemaUGV::SistemaUGVPesadoDual::uavCenital;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_los;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_blos;
        expose SistemaUGV::SistemaUGVPesadoDual::c_rf_uav;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::navegacion;
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::c_nav_video_comms;
        expose SistemaUGV::PlataformaUGV::c_bus_comms_control;
        expose SistemaUGV::PlataformaUGV::c_comms_frenado_ctrl;
        expose SistemaUGV::PlataformaUGV::c_comms_modo_nav;
    }

    // Vista 10: Interconexión interna detallada del Subsistema de Comunicaciones Embarcado (IBD interno)
    view vistaInternaComunicaciones : InterconnectionView {
        doc /* Muestra la arquitectura interna de transceptores (LOS, BLOS, CNR), módulo criptográfico COMSEC, gestor de redundancia QoS/PACE, supervisor watchdog de frenado failsafe y matriz de antenas del UGV (RCOM-01..03, RSW-06, RGEN-09, RGEN-17, RLT1-10) */
        expose SubsistemaComunicaciones::SistemaComunicacionesEmbarcado;
    }

    // Vista 10: Interconexiones internas de la Planta Motriz Hibrida (equivalente a IBD)
    view vistaConexionesPlantaMotriz : InterconnectionView {
        doc /* Muestra los bloques generales de la planta motriz hibrida serie y sus flujos internos de combustible, eje mecanico, potencia electrica y datos de gestion del PMS (RGEN-11, RGEN-13, RGEN-19, RLT1-09) */
        expose SubsistemaPlantaMotriz::PlantaMotrizHibrida;
    }

    // Vista 11: Estructura de la Planta Motriz Hibrida (equivalente a BDD)
    view vistaEstructuraPlantaMotriz : GeneralView {
        doc /* Muestra la jerarquia de bloques generales de la planta motriz hibrida y sus puertos */
        expose SubsistemaPlantaMotriz::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 12: Planta Motriz integrada con los subsistemas que alimenta (equivalente a IBD)
    view vistaConexionesPlantaMotrizSistema : InterconnectionView {
        doc /* Muestra la planta motriz junto con control, navegacion, comunicaciones, carga de pago y UAV, y las conexiones de potencia y datos entre ellos. El montaje en barcaza (c_barcaza_powertrain) y la traccion hacia el tren de rodaje (c_power_traction) se muestran en vistaConexionesPlataforma */
        expose SistemaUGV::PlataformaUGV::plantaMotriz;
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::navegacion;
        expose SistemaUGV::PlataformaUGV::comunicaciones;
        expose SistemaUGV::PlataformaUGV::iluminacion;
        expose SistemaUGV::PlataformaUGV::c_power_control;
        expose SistemaUGV::PlataformaUGV::c_power_navegacion;
        expose SistemaUGV::PlataformaUGV::c_power_comms;
        expose SistemaUGV::PlataformaUGV::c_power_iluminacion;
        expose SistemaUGV::PlataformaUGV::c_pms_control;
        expose SistemaUGV::SistemaUGVPesadoDual::cargaPagoMision;
        expose SistemaUGV::SistemaUGVPesadoDual::uavCenital;
        expose SistemaUGV::SistemaUGVPesadoDual::c_payload_power;
        expose SistemaUGV::SistemaUGVPesadoDual::c_uav_power;
    }

    // Vista 13: Contexto operacional caja negra del Dominio del Problema (Fase 1 - IBD)
    view vistaContextoProblema : InterconnectionView {
        doc /* Muestra el Sistema UGV como caja negra rodeado por los actores humanos, sistemas externos y entorno (Modelos/00_problema.sysml) */
        expose Problema::ContextoSistemaUGV;
    }

    // Vista 14: Arquitectura Conceptual de Subsistemas del Problema (Fase 2 - BDD)
    view vistaArquitecturaConceptual : GeneralView {
        doc /* Muestra los 10 subsistemas conceptuales de alto nivel del Dominio del Problema para trazabilidad hacia Fase 3 (Modelos/00_problema.sysml) */
        expose Problema::ArquitecturaConceptualUGV;
        filter @SysML::PartUsage or @SysML::PartDefinition;
    }

    // Vista 15: Estructura del Subsistema de Estaciones de Control Remoto (BDD - @juanuniovi)
    view vistaEstructuraEstacionesControl : GeneralView {
        doc /* Muestra la arquitectura estructural y puertos de PuestoMandoPortable (PMP), ConsolaPortableCPT (CPT) y todas sus subpartes tipadas (Anexo I §1.3, ROPE-01..03, RPdO-01/05/06/07, RGEN-09) */
        expose SubsistemaEstacionesControl::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 16: Interconexiones internas del Puesto de Mando Portable - PMP (IBD - @juanuniovi)
    view vistaConexionesPMP : InterconnectionView {
        doc /* Muestra las conexiones internas de mando C2, conmutacion NORMAL/SIGILOSO (RGEN-09), video 360/UAV, enlace RF BLOS, bus de estacion y alimentacion auxiliar del PMP */
        expose SubsistemaEstacionesControl::PuestoMandoPortable;
    }

    // Vista 17: Interconexiones internas de la Consola Portable de Teleoperacion - CPT (IBD - @juanuniovi)
    view vistaConexionesCPT : InterconnectionView {
        doc /* Muestra la arquitectura compacta de 3 bloques de la CPT (mandos y pantalla, selector NORMAL/SIGILOSO RGEN-09 y radio LOS) con sus 4 conexiones internas */
        expose SubsistemaEstacionesControl::ConsolaPortableCPT;
    }

    // Vista 18: Estructura del Subsistema de Cargas de Pago Modulares (BDD - @juanuniovi)
    view vistaEstructuraCargasPago : GeneralView {
        doc /* Muestra la jerarquia caja negra de CargaPagoModular y sus tres modulos intercambiables (ISTAR CP-05 en PI-2, Logistico CP-07 y MEDEVAC CP-08 en PI-3) con sus puertos comunes (RGEN-28, RLT1-07 derivado, RLT1-13) */
        expose SubsistemaCargasPago::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 19: Estructura del Subsistema de Barcaza Estructural (BDD - @josescobedov)
    view vistaEstructuraBarcaza : GeneralView {
        doc /* Muestra la descomposicion estructural y puertos de BarcazaEstructural, ChasisProtegidoEnV, CabestranteAutoRecuperacion y GanchoRemolqueSTANAG (RGEN-03, RGEN-10, RGEN-23/26, RGEN-28, RLT1-06) */
        expose SubsistemaBarcaza::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 20: Interconexiones internas de la Barcaza Estructural (IBD - @josescobedov)
    view vistaConexionesBarcaza : InterconnectionView {
        doc /* Muestra las conexiones mecanicas internas entre el chasis protegido en V, el cabestrante de autorrecuperacion y el gancho STANAG 4101 */
        expose SubsistemaBarcaza::BarcazaEstructural::chasisProtegidoEnV;
        expose SubsistemaBarcaza::BarcazaEstructural::cabestranteAutoRecuperacion;
        expose SubsistemaBarcaza::BarcazaEstructural::ganchoRemolqueSTANAG4101;
        expose SubsistemaBarcaza::BarcazaEstructural::c_chasis_cabestrante;
        expose SubsistemaBarcaza::BarcazaEstructural::c_chasis_gancho;
    }

    // Vista 21: Estructura del Subsistema de Tren de Rodaje (BDD - @josescobedov)
    view vistaEstructuraTrenRodaje : GeneralView {
        doc /* Muestra la descomposicion estructural y puertos de TrenRodajeRuedas, RuedaTraccionIndependiente, SuspensionNeumaticaRegulable, ServodireccionMultieje y SistemaFrenadoServicio (RLT1-01..05) */
        expose SubsistemaTrenRodaje::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 22: Interconexiones internas del Tren de Rodaje (IBD - @josescobedov)
    view vistaConexionesTrenRodaje : InterconnectionView {
        doc /* Muestra las conexiones mecanicas y de frenado regenerativo internas entre suspension neumatica, ruedas de traccion independiente, servodireccion multieje y sistema de frenado de servicio */
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::suspensionNeumatica;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::ruedas;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::servodireccion;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::sistemaFrenadoServicio;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::c_suspension_ruedas;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::c_direccion_ruedas;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::c_freno_ruedas;
        expose SubsistemaTrenRodaje::TrenRodajeRuedas::c_freno_regen_ruedas;
    }

    // Vista 23: Interconexiones conjuntas de Barcaza y Tren de Rodaje en la Plataforma (IBD - @josescobedov)
    view vistaConexionesBarcazaRodaje : InterconnectionView {
        doc /* Muestra la cadena estructural y de movilidad de la plataforma: barcaza acoplada al tren de rodaje, alimentacion electrica de traccion desde planta motriz y consignas drive-by-wire desde control */
        expose SistemaUGV::PlataformaUGV::barcaza;
        expose SistemaUGV::PlataformaUGV::rodaje;
        expose SistemaUGV::PlataformaUGV::plantaMotriz;
        expose SistemaUGV::PlataformaUGV::control;
        expose SistemaUGV::PlataformaUGV::c_barcaza_rodaje;
        expose SistemaUGV::PlataformaUGV::c_barcaza_powertrain;
        expose SistemaUGV::PlataformaUGV::c_barcaza_control;
        expose SistemaUGV::PlataformaUGV::c_power_traction;
        expose SistemaUGV::PlataformaUGV::c_drive_by_wire;
    }

    // Vista 24: Estructura del Subsistema UAV de Apoyo Cenital (BDD - @PelayoPacheRodriguez)
    view vistaEstructuraUAVCenital : GeneralView {
        doc /* Muestra la arquitectura estructural del UAV cenital, el cable umbilical desacoplable y las partes internas del dron (rotores, bateria y controlador de vuelo) */
        expose SubsistemaUAVCenital::*;
        filter @SysML::PartUsage or @SysML::PartDefinition
            or @SysML::PortUsage or @SysML::PortDefinition;
    }

    // Vista 25: Interconexiones internas del UAV de Apoyo Cenital (IBD - @PelayoPacheRodriguez)
    view vistaConexionesUAVCenital : InterconnectionView {
        doc /* Muestra las conexiones internas desde la estacion de techo y cable umbilical hasta el dron (incluidas sus partes internas), camara y antena/rele RF */
        expose SubsistemaUAVCenital::UAVApoyoCenital;
        expose SubsistemaUAVCenital::UAVApoyoCenital::dronAereoExploracion;
    }
}

