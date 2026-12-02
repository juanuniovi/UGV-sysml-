package SubsistemaBarcaza {
    doc /* Definicion del bastidor estructural y barcaza comun del UGV (RGEN-03, RGEN-10, RGEN-23/26, RGEN-28, RLT1-06, RLT1-14) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Subcomponentes Estructurales ---

    part def ChasisProtegidoEnV {
        doc /* Casco inferior con geometria en V para deflexion de onda expansiva contra minas terrestres e IEDs y bastidor portante comun (RGEN-03, RGEN-28) */
        attribute nivelProteccionSTANAG : Integer;
        attribute masaKg : Masa;
        attribute longitudTotalMm : Longitud;
        attribute anchuraTotalMm : Longitud;
        attribute alturaTotalMm : Longitud;

        // Puertos de anclaje mecanico interno para subcomponentes propios
        port anclajeCabestrante : MechanicalMountPort;
        port anclajeGanchoRemolque : MechanicalMountPort;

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
        attribute capacidadTiroKN : Fuerza;
        attribute masaKg : Masa;
        attribute potenciaConsumoKW : Potencia;
        attribute incluyePuntosEslingas : Boolean;

        port anclajeChasis : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
    }

    part def GanchoRemolqueSTANAG {
        doc /* Dispositivo de enganche y recuperacion trasero normalizado militar compatible STANAG 4101 para arrastre >= 3000 kg (RGEN-10, RLT1-14) */
        attribute normaSTANAG : String;
        attribute compatibleSTANAG4101 : Boolean;
        attribute capacidadArrastreKg : Masa;
        attribute esEscamoteable : Boolean;
        attribute masaKg : Masa;

        port anclajeChasis : MechanicalMountPort;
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
        doc /* El chasis inferior debe incorporar geometria en V para desviar la onda de choque de minas e IEDs (RGEN-03). Requisito derivado de diseno interno (mas restrictivo que el pliego): nivel minimo STANAG >= 1 para fijar un umbral verificable de proteccion estructural. */
        require constraint { chasis.nivelProteccionSTANAG >= 1 }
    }

    requirement def ReqCabestranteAutoRecuperacion {
        subject cabestrante : CabestranteAutoRecuperacion;
        doc /* Capacidad de auto-recuperacion del vehiculo mediante cabestrante motorizado y puntos de anclaje con eslingas (RGEN-23, RGEN-26). Requisito derivado de diseno interno (mas restrictivo que el pliego): fuerza de tiro minima >= 50.0 kN para garantizar margen de rescate sobre la masa maxima en orden de mision (9000 kg). */
        require constraint { cabestrante.capacidadTiroKN >= 50.0 and cabestrante.incluyePuntosEslingas }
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

        // Puerto de alimentacion electrica para el cabestrante motorizado (dependencia externa con Planta Motriz)
        port powerInputCabestrante : ElectricalPowerPort;

        // Conexiones estructurales internas (IBD)
        connection c_chasis_cabestrante connect chasisProtegidoEnV.anclajeCabestrante to cabestranteAutoRecuperacion.anclajeChasis;
        connection c_chasis_gancho connect chasisProtegidoEnV.anclajeGanchoRemolque to ganchoRemolqueSTANAG4101.anclajeChasis;

        // Conexiones hacia los puertos de contorno de la barcaza
        connection c_barcaza_rodaje connect chasisProtegidoEnV.rodajeMount to rodajeMount;
        connection c_barcaza_powertrain connect chasisProtegidoEnV.powertrainMount to powertrainMount;
        connection c_barcaza_avionica connect chasisProtegidoEnV.avionicaMount to avionicaMount;
        connection c_barcaza_carga_frontal connect chasisProtegidoEnV.interfazFrontalCarga to interfazFrontalCarga;
        connection c_barcaza_carga_superior connect chasisProtegidoEnV.interfazSuperiorCarga to interfazSuperiorCarga;
        connection c_barcaza_carga_trasera connect chasisProtegidoEnV.interfazTraseraCarga to interfazTraseraCarga;
        connection c_barcaza_power_cabestrante connect powerInputCabestrante to cabestranteAutoRecuperacion.powerInput;

        // Asignacion funcional de Fase 2
        perform action soportarYProteger : SoportarYProtegerEstructura;

        // Relaciones de satisfaccion unica de requisitos
        satisfy requirement : ReqBarcazaComun;
        satisfy requirement : ReqProteccionCascoEnV by chasisProtegidoEnV;
        satisfy requirement : ReqCabestranteAutoRecuperacion by cabestranteAutoRecuperacion;
        satisfy requirement : ReqGanchoSTANAG4101 by ganchoRemolqueSTANAG4101;
        satisfy requirement : ReqMasaTaraPlataforma;
    }
}
