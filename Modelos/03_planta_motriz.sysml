package SubsistemaPlantaMotriz {
    doc /* Planta motriz hibrida: motor biocombustible + baterias modo silencioso (RGEN-11..19) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // =========================================================================
    // 1. Puertos locales del subsistema
    // =========================================================================
    port def PuertoCombustible {
        doc /* Suministro de combustible (HVO / biocombustible) desde el deposito hacia el motor de combustion */
    }

    port def PuertoEjeMecanico {
        doc /* Transmision de par y giro mecanico desde el motor de combustion hacia el generador electrico */
    }

    // =========================================================================
    // 2. Bloques generales de la planta motriz (estructura, sin dimensionado)
    // =========================================================================
    part def DepositoCombustible {
        doc /* Deposito de combustible que alimenta al motor de combustion con biocombustible 100 % (RGEN-11) */
        port bocaRepostaje : ~PuertoCombustible;      // Entrada de combustible desde el exterior (repostaje)
        port salidaCombustible : PuertoCombustible;
        port datosGestion : DataBusPort;         // Nivel de combustible hacia el PMS
    }

    part def MotorCombustionBiocombustible {
        doc /* Motor de combustion interna compatible con biocombustible 100 % que acciona exclusivamente el generador electrico. La arquitectura hibrida serie es una decision de diseno; RGEN-11 solo exige propulsion hibrida con baterias, motor electrico y motor de combustion compatible con biocombustible 100 % */
        port entradaCombustible : ~PuertoCombustible;
        port ejeSalida : PuertoEjeMecanico;
        port datosGestion : DataBusPort;         // Arranque, parada y estado hacia el PMS
    }

    part def GeneradorElectrico {
        doc /* Generador accionado por el motor de combustion que produce la potencia electrica del bus de alta tension y recarga las baterias (RGEN-11) */
        port ejeEntrada : ~PuertoEjeMecanico;
        port salidaPotencia : ElectricalPowerPort;
        port datosGestion : DataBusPort;
    }

    part def PackBateriasTraccion {
        doc /* Pack de baterias de traccion recargable que permite el modo puramente electrico sigiloso sin motor de combustion (RGEN-13) */
        port puertoPotencia : ElectricalPowerPort; // Carga y descarga (bidireccional)
        port datosGestion : DataBusPort;           // BMS: estado de carga y salud hacia el PMS
    }

    part def UnidadDistribucionPotencia {
        doc /* Bus de alta tension que reune la potencia del generador y de las baterias y la reparte hacia traccion, baja tension, exportacion y la salida auxiliar del cabestrante de autorrecuperacion (RLT1-09, RGEN-23/26). Admite ademas la recarga de las baterias desde puntos de recarga externos (RGEN-18, OPCIONAL). La energia regenerada en las frenadas vuelve desde el tren de rodaje por la salida de traccion hacia las baterias. */
        port entradaGenerador : ElectricalPowerPort;
        port puertoBaterias : ElectricalPowerPort;
        port salidaTraccion : ElectricalPowerPort;
        port salidaBajaTension : ElectricalPowerPort;
        port salidaExportacion : ElectricalPowerPort;
        port salidaAuxiliar : ElectricalPowerPort;    // Cabestrante de autorrecuperacion de la barcaza (RGEN-23, RGEN-26)
        port entradaRecargaExterna : ElectricalPowerPort; // Recarga enchufable desde puntos de recarga externos (RGEN-18, OPCIONAL)
        port datosGestion : DataBusPort;
    }

    part def ConvertidorBajaTension {
        doc /* Convertidor de alta a baja tension que alimenta la avionica embarcada (control, navegacion y comunicaciones) */
        port entradaAltaTension : ElectricalPowerPort;
        port salidaBajaTension : ElectricalPowerPort;
        port datosGestion : DataBusPort;
    }

    part def GestionEnergiaPMS {
        doc /* Sistema de gestion de energia (PMS): decide que fuentes aportan y que consumidores reciben potencia segun el modo de operacion ordenado por Control, incluido el modo sigiloso solo electrico (RGEN-09, RGEN-13) */
        port busExterno : DataBusPort;           // Ordenes y estado con el subsistema de Control
        port enlaceDeposito : DataBusPort;
        port enlaceMotor : DataBusPort;
        port enlaceGenerador : DataBusPort;
        port enlaceBaterias : DataBusPort;
        port enlaceDistribucion : DataBusPort;
        port enlaceConvertidor : DataBusPort;
        port enlaceExportacion : DataBusPort;
    }

    part def ModuloExportacionPotencia {
        doc /* Modulo de exportacion de potencia hacia cargas de pago, recarga del UAV y consumidores externos a la plataforma (RGEN-19) */
        port entradaPotencia : ElectricalPowerPort;
        port salidaPotencia : ElectricalPowerPort;
        port datosGestion : DataBusPort;
    }

    // --- Flujo Funcional de Fase 2 (alineado con Problema::Func_GenerarYGestionarEnergia) ---

    action def GenerarYGestionarEnergia {
        doc /* Flujo funcional de la planta motriz gobernado por el PMS: generar, almacenar, regenerar, distribuir y exportar energia en modo hibrido o puramente electrico (RGEN-11, RGEN-12, RGEN-13, RGEN-18, RGEN-19) */
        action operarModoHibridoNormal;        // Motor-generador y baterias aportan al bus de alta tension (RGEN-11)
        action operarModoPuramenteElectrico;   // Motor de combustion apagado, solo baterias (RGEN-13)
        action regenerarEnergiaFrenada;        // Energia de frenada devuelta a las baterias (RGEN-12)
        action exportarEnergia;                // Potencia hacia consumidores externos (RGEN-19, OPCIONAL)
        action recargarDesdeRedExterna;        // Recarga de baterias en punto de recarga (RGEN-18, OPCIONAL)
    }

    // =========================================================================
    // 3. Bloque principal de la planta motriz hibrida
    // =========================================================================
    part def PlantaMotrizHibrida {
        attribute potenciaNominalKW : Potencia;
        attribute capacidadBateriaKWh : Energia;      // Energia del pack de traccion, en kWh
        attribute potenciaExportacionKW : Potencia;   // Capacidad de exportacion a consumidores externos (RGEN-19)
        // Medidas de Efectividad (MoEs) del subsistema
        attribute masaSubsistemaKg : Masa;              // Masa total de la planta motriz instalada
        attribute capacidadDepositoL : Real;            // Volumen util del deposito de biocombustible, en litros
        attribute potenciaGeneracionKW : Potencia;      // Potencia electrica continua del grupo motor-generador
        attribute potenciaDescargaBateriaKW : Potencia; // Potencia continua de descarga del pack de traccion
        attribute recargaPorMotorCombustion : Boolean;     // Recarga de baterias por el grupo motor-generador (RGEN-12)
        attribute recargaPorFrenadaRegenerativa : Boolean; // Recarga de baterias con la energia regenerada en las frenadas (RGEN-12)
        attribute recargaEnchufable : Boolean;             // Recarga desde puntos de recarga externos (RGEN-18, OPCIONAL)

        // Componentes funcionales
        part depositoCombustible : DepositoCombustible;
        part motorCombustionBiocombustible : MotorCombustionBiocombustible; // HVO 100% (RGEN-11)
        part generadorElectrico : GeneradorElectrico;
        part packBateriasTraccion : PackBateriasTraccion;          // Autonomia silenciosa >= 2 h o 100 km (RGEN-15)
        part distribucionPotencia : UnidadDistribucionPotencia;
        part convertidorBajaTension : ConvertidorBajaTension;
        part gestionEnergiaPMS : GestionEnergiaPMS;              // Power Management System
        part moduloExportacionPotencia : ModuloExportacionPotencia;     // Exportacion continua 120 kW (RGEN-19)

        // Puertos
        port chassisMount : MechanicalMountPort;
        port powerOutputTraction : ElectricalPowerPort;
        port powerOutputAvionics : ElectricalPowerPort;
        port powerOutputPayload : ElectricalPowerPort;
        port powerOutputAuxiliar : ElectricalPowerPort; // Cabestrante de autorrecuperacion (RGEN-23, RGEN-26; Issue #31)
        port powerInputRecargaExterna : ElectricalPowerPort; // Toma de recarga enchufable (RGEN-18, OPCIONAL)
        port fuelRefillInlet : ~PuertoCombustible;          // Boca de repostaje de biocombustible (RGEN-11)
        port controlBus : DataBusPort;

        // Cadena de generacion termica (combustible -> eje -> electricidad)
        connection c_deposito_motor connect depositoCombustible.salidaCombustible to motorCombustionBiocombustible.entradaCombustible;
        connection c_motor_generador connect motorCombustionBiocombustible.ejeSalida to generadorElectrico.ejeEntrada;
        connection c_generador_distribucion connect generadorElectrico.salidaPotencia to distribucionPotencia.entradaGenerador;

        // Almacenamiento y reparto de potencia electrica
        connection c_baterias_distribucion connect packBateriasTraccion.puertoPotencia to distribucionPotencia.puertoBaterias;
        connection c_distribucion_convertidor connect distribucionPotencia.salidaBajaTension to convertidorBajaTension.entradaAltaTension;
        connection c_distribucion_exportacion connect distribucionPotencia.salidaExportacion to moduloExportacionPotencia.entradaPotencia;

        // Enlaces de datos del sistema de gestion de energia (PMS)
        connection c_pms_deposito connect gestionEnergiaPMS.enlaceDeposito to depositoCombustible.datosGestion;
        connection c_pms_motor connect gestionEnergiaPMS.enlaceMotor to motorCombustionBiocombustible.datosGestion;
        connection c_pms_generador connect gestionEnergiaPMS.enlaceGenerador to generadorElectrico.datosGestion;
        connection c_pms_baterias connect gestionEnergiaPMS.enlaceBaterias to packBateriasTraccion.datosGestion;
        connection c_pms_distribucion connect gestionEnergiaPMS.enlaceDistribucion to distribucionPotencia.datosGestion;
        connection c_pms_convertidor connect gestionEnergiaPMS.enlaceConvertidor to convertidorBajaTension.datosGestion;
        connection c_pms_exportacion connect gestionEnergiaPMS.enlaceExportacion to moduloExportacionPotencia.datosGestion;

        // Enlaces con los puertos de contorno de la planta motriz
        binding b_salida_traccion bind powerOutputTraction = distribucionPotencia.salidaTraccion;
        binding b_salida_avionica bind powerOutputAvionics = convertidorBajaTension.salidaBajaTension;
        binding b_salida_carga bind powerOutputPayload = moduloExportacionPotencia.salidaPotencia;
        binding b_salida_auxiliar bind powerOutputAuxiliar = distribucionPotencia.salidaAuxiliar;
        binding b_entrada_recarga_externa bind powerInputRecargaExterna = distribucionPotencia.entradaRecargaExterna;
        binding b_boca_repostaje bind fuelRefillInlet = depositoCombustible.bocaRepostaje;
        binding b_bus_control bind controlBus = gestionEnergiaPMS.busExterno;

        // Asignacion funcional de Fase 2
        perform action gestionarEnergia : GenerarYGestionarEnergia;

        // Relaciones de satisfaccion unica de requisitos
        satisfy requirement : ReqPotenciaMinimaPlataforma;
        satisfy requirement : ReqExportacionEnergia;
        satisfy requirement : ReqRecargaBaterias;
        satisfy requirement : ReqMovilidadHibridaEnchufable;
        satisfy requirement : ReqMasaPlantaMotriz;
        satisfy requirement : ReqCapacidadBateria;
        satisfy requirement : ReqCapacidadDeposito;
        satisfy requirement : ReqPotenciaGeneracion;
        satisfy requirement : ReqPotenciaDescargaBateria;
    }

    requirement def ReqPotenciaMinimaPlataforma {
        subject planta : PlantaMotrizHibrida;
        doc /* La potencia total del sistema de propulsion sera de 140 kW (o 190 CV), como minimo (RLT1-09). */
        require constraint { planta.potenciaNominalKW >= 140.0 }
    }

    requirement def ReqExportacionEnergia {
        subject planta : PlantaMotrizHibrida;
        doc /* [OPCIONAL] El sistema de propulsion del vehiculo debera poder exportar energia a otros sistemas externos a la plataforma, con una capacidad de generacion de energia de 120 kW, como minimo (RGEN-19). */
        require constraint { planta.potenciaExportacionKW >= 120.0 }
    }

    requirement def ReqRecargaBaterias {
        subject planta : PlantaMotrizHibrida;
        doc /* Las baterias montadas en el UGV deberan ser recargables por medio del motor de combustion interna y a traves de la energia regenerada en las frenadas (RGEN-12). */
        require constraint { planta.recargaPorMotorCombustion and planta.recargaPorFrenadaRegenerativa }
    }

    requirement def ReqMovilidadHibridaEnchufable {
        subject planta : PlantaMotrizHibrida;
        doc /* [OPCIONAL] El sistema de propulsion hibrido permitira una movilidad hibrida enchufable, esto es, la recarga de las baterias tanto por medio del motor de combustion y la regeneracion de energia en las frenadas como enchufandolo en puntos de recarga (RGEN-18). */
        require constraint { planta.recargaPorMotorCombustion and planta.recargaPorFrenadaRegenerativa and planta.recargaEnchufable }
    }

    // --- Requisitos derivados de diseno interno (estimaciones de partida, se revisaran en el dimensionado) ---

    requirement def ReqMasaPlantaMotriz {
        subject planta : PlantaMotrizHibrida;
        doc /* Requisito derivado de diseno interno (mas restrictivo que el pliego): la masa de la planta motriz instalada no superara 2500 kg, como presupuesto para respetar la tara de 3500-7000 kg (RLT1-06) y la masa en orden de mision <= 9000 kg (RLT1-08). */
        require constraint { planta.masaSubsistemaKg <= 2500.0 }
    }

    requirement def ReqCapacidadBateria {
        subject planta : PlantaMotrizHibrida;
        doc /* Requisito derivado de diseno interno: el pack de traccion tendra al menos 100 kWh para cubrir la autonomia en modo puramente electrico de 2 h o 100 km (RGEN-15). */
        require constraint { planta.capacidadBateriaKWh >= 100.0 }
    }

    requirement def ReqCapacidadDeposito {
        subject planta : PlantaMotrizHibrida;
        doc /* Requisito derivado de diseno interno: el deposito tendra al menos 200 L de biocombustible para cubrir la autonomia total de 8 h o 400 km (RGEN-14). */
        require constraint { planta.capacidadDepositoL >= 200.0 }
    }

    requirement def ReqPotenciaGeneracion {
        subject planta : PlantaMotrizHibrida;
        doc /* Requisito derivado de diseno interno: el grupo motor-generador entregara al menos 150 kW continuos para sostener la potencia de propulsion (RLT1-09) y la exportacion opcional (RGEN-19) con apoyo de las baterias. */
        require constraint { planta.potenciaGeneracionKW >= 150.0 }
    }

    requirement def ReqPotenciaDescargaBateria {
        subject planta : PlantaMotrizHibrida;
        doc /* Requisito derivado de diseno interno: en modo puramente electrico (RGEN-13) el pack de traccion podra entregar por si solo la potencia total de propulsion de 140 kW (RLT1-09). */
        require constraint { planta.potenciaDescargaBateriaKW >= 140.0 }
    }
}
