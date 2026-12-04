package SubsistemaBarcaza {
    doc /* Definicion del bastidor estructural y barcaza comun del UGV (RGEN-03, RGEN-10, RGEN-23/26, RGEN-28, RLT1-06, RLT1-14) */
    private import ScalarValues::*;
    private import TiposBase::*;
    private import Problema::*;

    // --- Items de Flujo y Puertos Direccionales Internos - Fase 3 (Bloque 3B) ---

    item def EsfuerzoTiroCabestrante {
        doc /* Esfuerzo mecanico de tiro transmitido por el cabestrante motorizado hacia el bastidor durante autorrecuperacion (RGEN-23, RGEN-26) */
        attribute fuerzaTiroKN : Fuerza;
    }

    item def EsfuerzoArrastreRemolque {
        doc /* Esfuerzo mecanico de arrastre transmitido desde el gancho STANAG 4101 hacia el bastidor (RGEN-10, RLT1-14) */
        attribute cargaArrastreKg : Masa;
    }

    port def PuertoTiroCabestrante {
        doc /* Puerto direccional de transmision del esfuerzo de tiro desde el cabestrante al chasis */
        out item esfuerzoTiro : EsfuerzoTiroCabestrante;
    }

    port def PuertoArrastreRemolque {
        doc /* Puerto direccional de transmision del esfuerzo de arrastre desde el gancho STANAG 4101 al chasis */
        out item esfuerzoArrastre : EsfuerzoArrastreRemolque;
    }

    // --- Subcomponentes Estructurales ---

    part def ChasisProtegidoEnV {
        doc /* Casco inferior con geometria en V para deflexion de onda expansiva contra minas terrestres e IEDs y bastidor portante comun (RGEN-03, RGEN-28) */
        attribute tieneGeometriaCascoEnV : Boolean;
        attribute nivelProteccionSTANAG : Integer; // Medida sin umbral contractual hasta dimensionado y catalogo
        attribute masaKg : Masa;
        attribute longitudTotalMm : Longitud;
        attribute anchuraTotalMm : Longitud;
        attribute alturaTotalMm : Longitud;

        // Puertos conjugados receptores de esfuerzos internos (Fase 3)
        port entradaEsfuerzoCabestrante : ~PuertoTiroCabestrante;
        port entradaEsfuerzoGancho : ~PuertoArrastreRemolque;

        // Puertos de montaje estructural propagados al contorno de la barcaza
        port rodajeMount : MechanicalMountPort;
        port powertrainMount : MechanicalMountPort;
        port avionicaMount : MechanicalMountPort;
        port interfazFrontalCarga : MechanicalMountPort;
        port interfazSuperiorCarga : MechanicalMountPort;
        port interfazTraseraCarga : MechanicalMountPort;
    }

    part def CabestranteAutoRecuperacion {
        doc /* Sistema de traccion mecanica motorizada para auto-rescate en pendientes y terreno farragoso, complementado con puntos de anclaje con eslingas (RGEN-23, RGEN-26) */
        attribute esMotorizadoAutoRecuperacion : Boolean;
        attribute capacidadTiroKN : Fuerza; // Medida sin umbral contractual hasta seleccion de catalogo y calculo
        attribute masaKg : Masa;
        attribute potenciaConsumoKW : Potencia;
        attribute incluyePuntosEslingas : Boolean;

        port salidaEsfuerzoChasis : PuertoTiroCabestrante;
        port powerInput : ElectricalPowerPort;
        port controlInput : DataBusPort;
    }

    part def GanchoRemolqueSTANAG {
        doc /* Dispositivo de enganche y recuperacion trasero normalizado militar compatible STANAG 4101 para arrastre >= 3000 kg (RGEN-10, RLT1-14) */
        attribute normaSTANAG : String;
        attribute compatibleSTANAG4101 : Boolean;
        attribute capacidadArrastreKg : Masa;
        attribute esEscamoteable : Boolean;
        attribute masaKg : Masa;

        port salidaEsfuerzoChasis : PuertoArrastreRemolque;
    }

    // --- Flujo Funcional de Fase 2 (alineado con Problema::Func_SoportarYProteger) ---

    action def SoportarYProtegerEstructura {
        doc /* Flujo funcional de soporte estructural: sustentar subsistemas y cargas en interfaces normalizadas, proteger el bastidor con casco en V y ejecutar operaciones de autorrecuperacion y remolque (RGEN-03, RGEN-10, RGEN-23/26, RGEN-28) */
        action soportarCargasYSubsistemas;
        action protegerCascoEnV;
        action ejecutarRecuperacionYRemolque;
    }

    // --- Requisitos Trazables del Pliego ---

    requirement def ReqBarcazaComun {
        subject barcaza : BarcazaEstructural;
        doc /* La plataforma debe basarse en una arquitectura de barcaza comun y modular para toda la familia de variantes del lote, dotada de interfaces normalizadas para cargas de pago (RGEN-03, RGEN-28). */
        require constraint { barcaza.esBarcazaComunModular and barcaza.numInterfacesCarga >= 3 }
    }

    requirement def ReqProteccionCascoEnV {
        subject chasis : ChasisProtegidoEnV;
        doc /* El chasis inferior debe incorporar geometria en V para desviar la onda de choque de minas e IEDs (RGEN-03). */
        require constraint { chasis.tieneGeometriaCascoEnV }
    }

    requirement def ReqCabestranteAutoRecuperacion {
        subject cabestrante : CabestranteAutoRecuperacion;
        doc /* Capacidad de auto-recuperacion del vehiculo mediante cabestrante motorizado y puntos de anclaje con eslingas (RGEN-23, RGEN-26). */
        require constraint { cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas }
    }

    requirement def ReqGanchoSTANAG4101 {
        subject gancho : GanchoRemolqueSTANAG;
        doc /* Puntos de anclaje de remolque trasero compatibles con el estandar militar STANAG 4101 para arrastre >= 3000 kg (RGEN-10, RLT1-14). */
        require constraint { gancho.compatibleSTANAG4101 and gancho.capacidadArrastreKg >= 3000.0 }
    }

    requirement def ReqMasaTaraPlataforma {
        subject barcaza : BarcazaEstructural;
        doc /* La masa en vacio o tara de la plataforma con ruedas debe situarse entre 3500 y 7000 kg (RLT1-06, Anexo I §3.2.1). */
        require constraint { barcaza.masa >= 3500.0 and barcaza.masa <= 7000.0 }
    }

    // --- Requisitos Verificables del Sistema - Fase 3 (SR-EST-01..05) ---

    requirement def SysReq {
        doc /* Definicion base local para requisitos de sistema verificables de Fase 3 (solucion) */
        attribute pliego : String;
        attribute prioridad : String;
        attribute verificacion : String;
    }

    requirement <'SR-EST-01'> SR_EST_01 : SysReq {
        doc /* La barcaza estructural de la plataforma con ruedas shall mantener la masa en vacio (tara) entre 3500 kg y 7000 kg. */
        attribute :>> pliego = "RLT1-06";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject barcaza : BarcazaEstructural;
        require constraint { barcaza.masa >= 3500.0 and barcaza.masa <= 7000.0 }
    }
    dependency from SR_EST_01 to Problema::SN_MOV_01; // derivado de
    dependency from SR_EST_01 to Problema::MOE_01;    // refina

    requirement <'SR-EST-02'> SR_EST_02 : SysReq {
        doc /* La barcaza estructural shall implementar una arquitectura comun modular con al menos 3 interfaces mecanicas normalizadas (frontal, superior y trasera) para cargas de pago. */
        attribute :>> pliego = "RGEN-03";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "inspección";
        subject barcaza : BarcazaEstructural;
        require constraint { barcaza.esBarcazaComunModular and barcaza.numInterfacesCarga >= 3 }
    }
    dependency from SR_EST_02 to Problema::SN_MOD_01;              // derivado de
    dependency from SR_EST_02 to Problema::Func_SoportarYProteger; // refina

    requirement <'SR-EST-03'> SR_EST_03 : SysReq {
        doc /* El chasis inferior shall incorporar geometria en V para deflexion de onda expansiva frente a minas e IEDs. */
        attribute :>> pliego = "RGEN-03";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "análisis o simulación";
        subject chasis : ChasisProtegidoEnV;
        require constraint { chasis.tieneGeometriaCascoEnV }
    }
    dependency from SR_EST_03 to Problema::SN_PRO_01;              // derivado de
    dependency from SR_EST_03 to Problema::Func_SoportarYProteger; // refina

    requirement <'SR-EST-04'> SR_EST_04 : SysReq {
        doc /* El sistema de recuperacion shall integrar un cabestrante motorizado de autorrecuperacion y puntos de anclaje con eslingas. */
        attribute :>> pliego = "RGEN-23";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject cabestrante : CabestranteAutoRecuperacion;
        require constraint { cabestrante.esMotorizadoAutoRecuperacion and cabestrante.incluyePuntosEslingas }
    }
    dependency from SR_EST_04 to Problema::SN_LOG_01;              // derivado de
    dependency from SR_EST_04 to Problema::Func_SoportarYProteger; // refina

    requirement <'SR-EST-05'> SR_EST_05 : SysReq {
        doc /* El gancho de remolque trasero shall cumplir el estandar militar STANAG 4101 y soportar una capacidad de arrastre de al menos 3000 kg. */
        attribute :>> pliego = "RGEN-10";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject gancho : GanchoRemolqueSTANAG;
        require constraint { gancho.compatibleSTANAG4101 and gancho.capacidadArrastreKg >= 3000.0 }
    }
    dependency from SR_EST_05 to Problema::SN_LOG_01; // derivado de
    dependency from SR_EST_05 to Problema::MOE_12;    // refina

    // --- Subsistema de Barcaza Principal ---

    part def BarcazaEstructural {
        doc /* Bastidor estructural comun del UGV que integra el chasis protegido en V, el cabestrante de autorrecuperacion y el gancho trasero STANAG 4101 (RGEN-03, RGEN-10, RGEN-23/26, RGEN-28, RLT1-06, RLT1-14) */

        // Medidas de Efectividad (MoEs) y atributos fisicos de la barcaza
        attribute masa : Masa;
        attribute masaEstructuraPropiaKg : Masa;
        attribute longitudTotalMm : Longitud;
        attribute anchuraTotalMm : Longitud;
        attribute alturaTotalMm : Longitud;
        attribute esBarcazaComunModular : Boolean;
        attribute numInterfacesCarga : Integer = 3;

        // Elementos estructurales integrados
        part chasisProtegidoEnV : ChasisProtegidoEnV;
        part cabestranteAutoRecuperacion : CabestranteAutoRecuperacion;
        part ganchoRemolqueSTANAG4101 : GanchoRemolqueSTANAG;

        // Puertos de montaje mecanico interno (compatibles con 09_sistema_ugv.sysml)
        port rodajeMount : MechanicalMountPort;
        port powertrainMount : MechanicalMountPort;
        port avionicaMount : MechanicalMountPort;

        // Puntos de interfaz normalizados para cargas de pago (RGEN-28)
        port interfazFrontalCarga : MechanicalMountPort;
        port interfazSuperiorCarga : MechanicalMountPort;
        port interfazTraseraCarga : MechanicalMountPort;

        // Puertos de alimentacion electrica y control remoto del cabestrante motorizado
        port powerInputCabestrante : ElectricalPowerPort;
        port controlCabestrante : DataBusPort;

        // Conexiones estructurales internas tipadas con direccion (IBD Fase 3)
        connection c_chasis_cabestrante connect cabestranteAutoRecuperacion.salidaEsfuerzoChasis to chasisProtegidoEnV.entradaEsfuerzoCabestrante;
        connection c_chasis_gancho connect ganchoRemolqueSTANAG4101.salidaEsfuerzoChasis to chasisProtegidoEnV.entradaEsfuerzoGancho;

        // Conexiones hacia los puertos de contorno de la barcaza
        connection c_barcaza_rodaje connect chasisProtegidoEnV.rodajeMount to rodajeMount;
        connection c_barcaza_powertrain connect chasisProtegidoEnV.powertrainMount to powertrainMount;
        connection c_barcaza_avionica connect chasisProtegidoEnV.avionicaMount to avionicaMount;
        connection c_barcaza_carga_frontal connect chasisProtegidoEnV.interfazFrontalCarga to interfazFrontalCarga;
        connection c_barcaza_carga_superior connect chasisProtegidoEnV.interfazSuperiorCarga to interfazSuperiorCarga;
        connection c_barcaza_carga_trasera connect chasisProtegidoEnV.interfazTraseraCarga to interfazTraseraCarga;
        connection c_barcaza_power_cabestrante connect powerInputCabestrante to cabestranteAutoRecuperacion.powerInput;
        connection c_barcaza_ctrl_cabestrante connect controlCabestrante to cabestranteAutoRecuperacion.controlInput;

        // Asignacion funcional de Fase 2
        perform action soportarYProteger : SoportarYProtegerEstructura;

        // Relaciones de satisfaccion unica de requisitos (Fase 1-2 y Fase 3)
        satisfy requirement : ReqBarcazaComun;
        satisfy requirement : ReqProteccionCascoEnV by chasisProtegidoEnV;
        satisfy requirement : ReqCabestranteAutoRecuperacion by cabestranteAutoRecuperacion;
        satisfy requirement : ReqGanchoSTANAG4101 by ganchoRemolqueSTANAG4101;
        satisfy requirement : ReqMasaTaraPlataforma;

        satisfy SR_EST_01;
        satisfy SR_EST_02;
        satisfy SR_EST_03 by chasisProtegidoEnV;
        satisfy SR_EST_04 by cabestranteAutoRecuperacion;
        satisfy SR_EST_05 by ganchoRemolqueSTANAG4101;
    }

    // Trazabilidad de arquitectura logica hacia el subsistema conceptual de Fase 2
    dependency from BarcazaEstructural to Problema::SubsistemaEstructuralConceptual; // procede de
}
