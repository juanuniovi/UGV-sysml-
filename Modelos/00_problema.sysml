package Problema {
    doc /* Dominio del Problema (Fases 1 y 2) del Sistema UGV Pesado Dual (Lote 1 - Ruedas).
         * Ancla formal en SysML v2 para trazabilidad dependency de la Fase 3 (derivado de / refina / procede de).
         * Fuente: entregables/Fase1/analisis_necesidad_UGV.md y pliego oficial CPP 01/2026 AB (Contrato y Anexo I). */
    private import ScalarValues::*;
    private import TiposBase::*;

    // =========================================================================
    // 1. MEDIDAS DE EFECTIVIDAD GLOBALES (Fases 1 y 2 - Parameters: MOE-*)
    // =========================================================================
    attribute def MOE_01 :> Masa { doc /* Tara plataforma: umbral 3500..7000 kg (RLT1-06). Objetivo: no especificado. */ }
    attribute def MOE_02 :> Masa { doc /* Carga util minima: umbral >= 2000 kg (RLT1-07). Objetivo: no especificado. */ }
    attribute def MOE_03 :> Masa { doc /* Masa maxima en orden de mision: umbral <= 9000 kg (RLT1-08). */ }
    attribute def MOE_04 :> Potencia { doc /* Potencia total de propulsion: umbral >= 140 kW / 190 CV (RLT1-09). */ }
    attribute def MOE_05 :> Velocidad { doc /* Velocidad maxima en carretera: umbral >= 75 km/h (RLT1-03.a). */ }
    attribute def MOE_06 :> Velocidad { doc /* Velocidad maxima campo a traves: umbral >= 50 km/h (RLT1-03.b). */ }
    attribute def MOE_07 :> Real { doc /* Pendiente maxima superable: frontal >= 60 % y lateral >= 30 % (RLT1-03.c/d). */ }
    attribute def MOE_08 :> Longitud { doc /* Obstaculo vertical: umbral >= 30 cm; objetivo deseable 40 cm (RLT1-03.e). */ }
    attribute def MOE_09 :> Longitud { doc /* Vadeo sin preparacion: umbral >= 0.75 m en agua dulce y salada (RLT1-10). */ }
    attribute def MOE_10 :> Real { doc /* Autonomia total: umbral >= 8 h o >= 400 km (RGEN-14). */ }
    attribute def MOE_11 :> Real { doc /* Autonomia puramente electrica: umbral >= 2 h o >= 100 km (RGEN-15). */ }
    attribute def MOE_12 :> Masa { doc /* Arrastre remolque trasero STANAG 4101: umbral >= 3000 kg; gancho escamoteable deseable (RGEN-10, RLT1-14). */ }
    attribute def MOE_13 :> Velocidad { doc /* Velocidad de remolcado pasivo: umbral >= 65 km/h (RGEN-16). */ }
    attribute def MOE_14 :> Longitud { doc /* Navegacion autonoma sin GNSS: umbral >= 5 km con >= 3 tecnologias independientes (RNAV-01). */ }
    attribute def MOE_15 :> Longitud { doc /* Alcance comunicaciones BLOS: umbral >= 20 km (RCOM-02); [OPCIONAL] fibra >= 100 m (RCOM-05). */ }
    attribute def MOE_16 :> Real { doc /* Operacion climatica extrema: resistencia ambiental RGEN-06 y operacion hasta -30 C (Anexo I §6). */ }
    attribute def MOE_17 :> Potencia { doc /* [OPCIONAL] Exportacion externa >= 120 kW (RGEN-19) y movilidad hibrida enchufable (RGEN-18). */ }
    attribute def MOE_18 :> Integer { doc /* Madurez tecnologica: salto TRL 4 -> TRL 7 (Contrato §1). */ }

    // =========================================================================
    // 2. CONTEXTO CAJA NEGRA DEL SoI (Fase 1 - Structure)
    // =========================================================================
    part def SistemaUGV_Problema {
        doc /* Sistema de Interes (SoI) contractual del Lote 1 visto como caja negra (Anexo I §1.3):
             * engloba plataforma de ruedas, UAV de apoyo, PMP, CPT, auxiliares y cargas en alcance
             * (obligatorias CP-01/04/09/10/14 + opcionales representativas CP-05/07/08). */
        attribute masaTara : MOE_01;
        attribute cargaUtil : MOE_02;
        attribute masaOrdenMision : MOE_03;
        attribute potenciaPropulsion : MOE_04;
        attribute velocidadCarretera : MOE_05;
        attribute velocidadCampoTraves : MOE_06;
        attribute pendienteMaxima : MOE_07;
        attribute obstaculoVertical : MOE_08;
        attribute profundidadVadeo : MOE_09;
        attribute autonomiaTotal : MOE_10;
        attribute autonomiaElectrica : MOE_11;
        attribute arrastreRemolque : MOE_12;
        attribute velocidadRemolcado : MOE_13;
        attribute distanciaSinGNSS : MOE_14;
        attribute alcanceBLOS : MOE_15;
        attribute temperaturaExtrema : MOE_16;
        attribute potenciaExportable : MOE_17;
        attribute nivelTRL : MOE_18;

        // Interfaces externas de alto nivel (INFO, PWR, MAT)
        port interfazOperacionPMP : DataBusPort;
        port interfazOperacionCPT : DataBusPort;
        port interfazMantenimiento : DataBusPort;
        port interfazUnidadesSuperiores : DataBusPort;
        port interfazCommsYGNSS : RFPort;
        port interfazOtrosUxV : ElectricalPowerPort;
        port interfazAcompanamiento : DataBusPort;
        port interfazTransporteEstiba : MechanicalMountPort;
        port interfazTerrenoEntorno : MechanicalMountPort;
    }

    part def OperadorPMP {
        doc /* Operadores de conduccion/mision y carga util en el Puesto de Mando Portable (RPdO-06). */
        port mandoPMP : DataBusPort;
    }

    part def OperadorCPT {
        doc /* Operador de teleoperacion cercana en linea de vista mediante CPT (ROPE-03). */
        port mandoCPT : DataBusPort;
    }

    part def MantenedorLogistica {
        doc /* Personal de mantenimiento de 1er escalon, repostaje biocombustible 100 % y recarga (RGEN-07/08/11, ROPE-07.c). */
        port soporte : DataBusPort;
    }

    part def UnidadesSuperiores {
        doc /* Puestos de mando superiores receptores de productos de mision y video STANAG 4609 (ROPE-07.c, RSW-07/08). */
        port datosMision : DataBusPort;
    }

    part def OtrosUxVExternos {
        doc /* UAV adicional y UGV ligeros transportables externos al proyecto en modo Nodriza (CP-09, CP-10). */
        port recargaYAcople : ElectricalPowerPort;
    }

    part def VehiculosTripuladosYTropas {
        doc /* Unidades tripuladas acompanadas, vehiculos remolcadores (RGEN-16) y personal en Follow-Me/MEDEVAC. */
        port coordinacion : DataBusPort;
    }

    part def InfraestructuraComunicacionesYGNSS {
        doc /* Redes externas 5G, radio tactica militar, constelaciones SATCOM y GNSS (RCOM-01/02, RNAV-01). */
        port enlaceRF : RFPort;
    }

    part def MediosTransporteEstrategico {
        doc /* Aeronaves de ala fija (STANAG 3400) y transporte terrestre (UNE-EN 12195) para despliegue (RGEN-24/25). */
        port amarre : MechanicalMountPort;
    }

    part def EntornoTerrenoYObstaculos {
        doc /* Terreno, agua de vadeo, climatologia hasta -30 C, obstaculos estaticos/dinamicos y perturbaciones (RGEN-06, RLT1-03/10). */
        port contactoEntorno : MechanicalMountPort;
    }

    part def ContextoSistemaUGV {
        doc /* Diagrama de contexto operacional caja negra del Sistema UGV (Lote 1). */
        part soi : SistemaUGV_Problema;
        part operadorPMP : OperadorPMP;
        part operadorCPT : OperadorCPT;
        part mantenedor : MantenedorLogistica;
        part unidadesSuperiores : UnidadesSuperiores;
        part otrosUxV : OtrosUxVExternos;
        part vehiculosTripulados : VehiculosTripuladosYTropas;
        part infraestructuraRF : InfraestructuraComunicacionesYGNSS;
        part transporteEstrategico : MediosTransporteEstrategico;
        part entorno : EntornoTerrenoYObstaculos;

        connection ctx_pmp connect operadorPMP.mandoPMP to soi.interfazOperacionPMP;
        connection ctx_cpt connect operadorCPT.mandoCPT to soi.interfazOperacionCPT;
        connection ctx_mant connect mantenedor.soporte to soi.interfazMantenimiento;
        connection ctx_sup connect soi.interfazUnidadesSuperiores to unidadesSuperiores.datosMision;
        connection ctx_rf connect infraestructuraRF.enlaceRF to soi.interfazCommsYGNSS;
        connection ctx_uxv connect soi.interfazOtrosUxV to otrosUxV.recargaYAcople;
        connection ctx_tropas connect vehiculosTripulados.coordinacion to soi.interfazAcompanamiento;
        connection ctx_transp connect transporteEstrategico.amarre to soi.interfazTransporteEstiba;
        connection ctx_entorno connect entorno.contactoEntorno to soi.interfazTerrenoEntorno;
    }

    // =========================================================================
    // 3. NECESIDADES DE LOS STAKEHOLDERS (Fase 1 - Requirements: SN-*)
    // =========================================================================
    requirement def SN_OPS_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Operacion dual no tripulada sin exposicion humana: misiones civiles y militares con concepcion nativa no tripulada y madurez TRL 7 (Contrato §1; RGEN-01, RGEN-04, RGEN-27, ROPE-09). */
    }

    requirement def SN_MOD_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Modularidad, barcaza comun e intercambiabilidad de cargas mediante PI-1..PI-4 sin comprometer la estabilidad (RGEN-02, RGEN-03, RGEN-05, RGEN-28, RGEN-29, RLT1-12..14). */
    }

    requirement def SN_MOV_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Alta movilidad todoterreno sobre ruedas y acompanamiento a unidades tripuladas dentro de los limites de masa del Lote 1 (RLT1-01..08, RLT1-10, Anexo I §1.2). */
    }

    requirement def SN_ENE_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Propulsion hibrida sostenible (biocombustible 100 %), autonomia prolongada, sigilo acustico-termico electrico y opciones enchufable/exportacion (RGEN-11..15, RGEN-18/19, RLT1-09). */
    }

    requirement def SN_AUT_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Modos Fuera de linea, Teleoperado y Autonomo (5 submodos), deteccion/evasion en modo NORMAL y SIGILOSO, y frenado progresivo inhabilitable (RGEN-09, RGEN-17, ROPE-01..03, ROPE-05..10). */
    }

    requirement def SN_NAV_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Navegacion resiliente en entornos con GNSS denegado o degradado mediante >= 3 tecnologias independientes durante al menos 5 km (RNAV-01). */
    }

    requirement def SN_COM_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Comunicaciones robustas LOS/BLOS (>= 20 km) con alternativas 5G/radio militar/SATCOM, TRANSEC/COMSEC, deteccion de degradacion y auto-recuperacion (RCOM-01..05). */
    }

    requirement def SN_CON_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Puesto de mando portable (PMP y CPT) y consciencia situacional 360 diurna/nocturna/termica, iluminacion protegida, video STANAG 4609 y baja carga cognitiva (RGEN-20..22, RPdO-01..08, RSW-01..08). */
    }

    requirement def SN_UXV_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Apoyo aereo organico mediante UAV (Teleoperado y Cautivo Virtual) y capacidad nodriza para recarga y despliegue de otros UxV (RGEN-05, ROPE-04, RLT1-13 CP-09/10). */
    }

    requirement def SN_LOG_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Despliegue estrategico aereo/terrestre, arrastre de remolque >= 3000 kg, remolcado >= 65 km/h, auto-recuperacion y mantenimiento sencillo de 1er escalon (RGEN-07/08/10/16/23..26, RLT1-14). */
    }

    requirement def SN_PRO_01 {
        subject soi : SistemaUGV_Problema;
        doc /* Supervivencia ambiental extrema (hasta -30 C, proteccion de faros) y proteccion modular balistica/autodefensa en escenarios hostiles (RGEN-06, RGEN-21, RLT1-11, RLT1-13 CP-04, §6). */
    }

    // =========================================================================
    // 4. CASOS DE USO Y FUNCIONES CONCEPTUALES (Fases 1 y 2 - Behavior)
    // =========================================================================
    use case def UC_NRBQ {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        objective { doc /* Barrido y alerta en escenario NRBQ minimizando exposicion humana (Anexo I §6). */ }
    }

    use case def UC_ISTAR {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        objective { doc /* Inteligencia, vigilancia, adquisicion de objetivos y reconocimiento con CP-05 y UAV (Anexo I §6). */ }
    }

    use case def UC_SAR_MEDEVAC {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        actor tropas : VehiculosTripuladosYTropas;
        objective { doc /* Busqueda, rescate y evacuacion medica segura en lanzadera con CP-08 (Anexo I §6). */ }
    }

    use case def UC_TormentasInvernales {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        objective { doc /* Apertura y mantenimiento de viales bajo nieve/hielo hasta -30 C con CP-01 (Anexo I §6). */ }
    }

    use case def UC_TransporteLogistico {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        actor tropas : VehiculosTripuladosYTropas;
        objective { doc /* Transporte de suministros (CP-07) y arrastre de remolque (CP-14) en solitario o convoy (Anexo I §6). */ }
    }

    use case def UC_SistemaNodriza {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        actor otrosUxV : OtrosUxVExternos;
        objective { doc /* Transporte, recarga y proyeccion de UAV/UGV ligeros con CP-09 y CP-10 (Anexo I §6). */ }
    }

    use case def UC_MantenimientoPaz {
        subject soi : SistemaUGV_Problema;
        actor operador : OperadorPMP;
        objective { doc /* Patrulla disuasoria y estabilizacion con autoproteccion RWS CP-04 y proteccion modular (Anexo I §6). */ }
    }

    use case def UC_CicloMision {
        subject soi : SistemaUGV_Problema;
        actor operadorPMP : OperadorPMP;
        actor operadorCPT : OperadorCPT;
        actor mantenedor : MantenedorLogistica;
        actor superiores : UnidadesSuperiores;
        objective { doc /* Planeamiento offline, ejecucion teleoperada/autonoma, finalizacion, mantenimiento y entrega de datos (ROPE-07). */ }
    }

    // Funciones conceptuales de alto nivel (anclaje de refinamiento Fase 2 -> Fase 3)
    action def Func_SoportarYProteger { doc /* Soportar cargas en PI-1..PI-4, resistir entorno, amarre estrategico y recuperacion. */ }
    action def Func_DesplazarseTodoterreno { doc /* Impulsar, suspender, dirigir y frenar la plataforma sobre carretera y off-road. */ }
    action def Func_GenerarYGestionarEnergia { doc /* Generar, almacenar, regenerar, distribuir y exportar energia en modo hibrido o electrico. */ }
    action def Func_ControlarYGobernarAutonomia { doc /* Arbitrar modos/submodos, planificar trayectorias seguras y ejecutar frenado preventivo. */ }
    action def Func_PercibirYNavegar { doc /* Captar entorno 360, detectar obstaculos en NORMAL/SIGILOSO y localizar sin GNSS. */ }
    action def Func_IluminarEntorno { doc /* Proporcionar iluminacion perimetral 360 regulable y protegida. */ }
    action def Func_ComunicarLOSyBLOS { doc /* Mantener enlaces seguros LOS/BLOS, conmutacion y auto-recuperacion ante degradacion. */ }
    action def Func_SupervisarYTeleoperar { doc /* Planificar misiones y gobernar el UGV, UAV y cargas desde estaciones portables. */ }
    action def Func_ApoyarDesdeAire { doc /* Proporcionar observacion aerea cenital y rele BLOS en modo Teleoperado o Cautivo Virtual. */ }
    action def Func_EjecutarCargaMision { doc /* Ejecutar cometidos especificos de mision mediante modulos intercambiables de carga util. */ }

    // =========================================================================
    // 5. SUBSISTEMAS CONCEPTUALES (Fase 2 - Structure)
    // =========================================================================
    part def SubsistemaEstructuralConceptual {
        doc /* Subs. conceptual origen de 01_barcaza.sysml (Func_SoportarYProteger). */
        perform action soportarYProteger : Func_SoportarYProteger;
    }

    part def SubsistemaMovilidadConceptual {
        doc /* Subs. conceptual origen de 02_tren_rodaje.sysml (Func_DesplazarseTodoterreno). */
        perform action desplazarse : Func_DesplazarseTodoterreno;
    }

    part def SubsistemaEnergiaPropulsionConceptual {
        doc /* Subs. conceptual origen de 03_planta_motriz.sysml (Func_GenerarYGestionarEnergia). */
        perform action gestionarEnergia : Func_GenerarYGestionarEnergia;
    }

    part def SubsistemaControlAutonomiaConceptual {
        doc /* Subs. conceptual origen de 04_1_control.sysml (Func_ControlarYGobernarAutonomia). */
        perform action controlarAutonomia : Func_ControlarYGobernarAutonomia;
    }

    part def SubsistemaPercepcionNavConceptual {
        doc /* Subs. conceptual origen de 04_2_navegacion.sysml (Func_PercibirYNavegar). */
        perform action percibirYNavegar : Func_PercibirYNavegar;
    }

    part def SubsistemaIluminacionConceptual {
        doc /* Subs. conceptual origen de 04_3_iluminacion.sysml (Func_IluminarEntorno). */
        perform action iluminar : Func_IluminarEntorno;
    }

    part def SubsistemaComunicacionesConceptual {
        doc /* Subs. conceptual origen de 05_comunicaciones.sysml (Func_ComunicarLOSyBLOS). */
        perform action comunicar : Func_ComunicarLOSyBLOS;
    }

    part def SubsistemaMandoRemotoConceptual {
        doc /* Subs. conceptual origen de 06_estaciones_control.sysml (Func_SupervisarYTeleoperar). */
        perform action supervisar : Func_SupervisarYTeleoperar;
    }

    part def SubsistemaApoyoAereoConceptual {
        doc /* Subs. conceptual origen de 07_uav_cenital.sysml (Func_ApoyarDesdeAire). */
        perform action apoyarAereo : Func_ApoyarDesdeAire;
    }

    part def SubsistemaCargasMisionConceptual {
        doc /* Subs. conceptual origen de 08_cargas_pago.sysml (Func_EjecutarCargaMision). */
        perform action ejecutarCarga : Func_EjecutarCargaMision;
    }

    part def ArquitecturaConceptualUGV {
        doc /* Descomposicion conceptual de alto nivel del Sistema UGV (Fase 2) para trazabilidad hacia 01..08 en Fase 3. */
        part estructural : SubsistemaEstructuralConceptual;
        part movilidad : SubsistemaMovilidadConceptual;
        part energiaPropulsion : SubsistemaEnergiaPropulsionConceptual;
        part controlAutonomia : SubsistemaControlAutonomiaConceptual;
        part percepcionNavegacion : SubsistemaPercepcionNavConceptual;
        part iluminacion : SubsistemaIluminacionConceptual;
        part comunicaciones : SubsistemaComunicacionesConceptual;
        part mandoRemoto : SubsistemaMandoRemotoConceptual;
        part apoyoAereo : SubsistemaApoyoAereoConceptual;
        part cargasMision : SubsistemaCargasMisionConceptual;
    }
}
