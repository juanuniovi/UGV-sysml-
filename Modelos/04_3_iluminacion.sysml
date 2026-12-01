package SubsistemaIluminacion {
    doc /* Subsistema 4.3 de Iluminacion y Soporte Optico Perimetral (RGEN-20) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Items y Puertos de Control de Intensidad (ROPE-01, ROPE-02, RGEN-20) ---
    item def Intensidad {
        doc /* Item de consigna de intensidad luminica perimetral (0.0 a 100.0 %) modificable desde ROS2 via SistemaControl */
        attribute nivelPorcentaje : Real;
        attribute origenConsignaROS : String = "ROS2";
    }

    port def PuertoIntensidadIluminacion {
        doc /* Puerto de gobierno y transmision de consigna de intensidad luminica perimetral */
        out item intensidad : Intensidad;
    }

    // --- Accion de Iluminacion 360 Grados (RGEN-20) ---
    action def Iluminar360Grados {
        doc /* Accion de activacion y emision luminica perimetral en 360 grados (RGEN-20) */
        out emisionActiva : Boolean;
    }

    // --- Requisito Trazable del Pliego Oficial (RGEN-20) ---
    requirement def ReqConscienciaSituacionalIluminacion360 {
        subject ilum : SistemaIluminacion;
        doc /* El UGV debera disponer de medios de iluminacion perimetral en 360 grados para apoyar la consciencia situacional del operador y el trabajo nocturno o en baja visibilidad (RGEN-20). */
        require constraint { true }
    }

    // --- Definicion base local y requisitos verificables de Fase de Solucion (SR-ILU-*) ---
    requirement def SysReq {
        doc /* Definicion base local para requisitos de sistema verificables de Fase de Solucion */
        attribute pliego : String;
        attribute prioridad : String;
        attribute verificacion : String;
    }

    requirement <'SR-ILU-01'> SR_ILU_01 : SysReq {
        doc /* El sistema de iluminacion shall desplegar 4 focos en los puntos cardinales con apertura de 90 a 120 grados para cobertura perimetral de 360 grados (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "RGEN-20";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject ilum : SistemaIluminacion;
        require constraint {
            ilum.numFocos == 4 and
            ilum.anguloFocoMinDeg >= 90.0 and
            ilum.anguloFocoMaxDeg <= 120.0 and
            ilum.anguloCoberturaDeg >= 360.0
        }
    }

    dependency from SR_ILU_01 to ReqConscienciaSituacionalIluminacion360; // derivado de
    dependency from SR_ILU_01 to SistemaIluminacion;                       // refina

    requirement <'SR-ILU-02'> SR_ILU_02 : SysReq {
        doc /* El sistema de iluminacion shall permitir la regulacion dinamica de intensidad entre 0 y 100 por ciento mediante consigna ROS2 (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "RGEN-20";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "demostración";
        subject ilum : SistemaIluminacion;
        require constraint {
            ilum.intensidadModificableROS and
            ilum.rangoRegulacionMinPorcentaje == 0.0 and
            ilum.rangoRegulacionMaxPorcentaje == 100.0
        }
    }

    dependency from SR_ILU_02 to ReqConscienciaSituacionalIluminacion360; // derivado de
    dependency from SR_ILU_02 to Intensidad;                               // refina

    // --- Bloque Logico de Foco Cardinal ---
    part def FocoIluminacion {
        doc /* Foco LED cardinal de 90 a 120 grados con intensidad regulable desde ROS2 (RGEN-20) */
        attribute puntoCardinal : String;
        attribute anguloHazMinDeg : Real = 90.0;
        attribute anguloHazMaxDeg : Real = 120.0;
        attribute intensidadRegulableROS : Boolean = true;
        attribute rangoRegulacionMinPorcentaje : Real = 0.0;
        attribute rangoRegulacionMaxPorcentaje : Real = 100.0;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute flujoLuminosoLumenes : Real;
        attribute alcanceEfectivoMetros : Longitud;
        port powerInput : ElectricalPowerPort;
        port entradaIntensidad : ~PuertoIntensidadIluminacion;
    }

    dependency from FocoIluminacion to SistemaIluminacion; // procede de

    // --- Bloque Principal del Subsistema 4.3 de Iluminacion ---
    part def SistemaIluminacion {
        doc /* Arquitectura logica de 4 focos cardinales (90-120 deg) para cobertura 360 grados con intensidad regulable por ROS2 (RGEN-20) */

        // Atributos agregados de iluminacion perimetral 360 grados (RGEN-20)
        attribute numFocos : Integer = 4;
        attribute anguloFocoMinDeg : Real = 90.0;
        attribute anguloFocoMaxDeg : Real = 120.0;
        attribute intensidadModificableROS : Boolean = true;
        attribute masaTotalKg : Masa;
        attribute anguloCoberturaDeg : Real = 360.0;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceEfectivoMetros : Longitud;
        attribute flujoLuminosoLumenes : Real;
        attribute rangoRegulacionMinPorcentaje : Real = 0.0;
        attribute rangoRegulacionMaxPorcentaje : Real = 100.0;

        // Subpartes logicas: 4 focos en los puntos cardinales del UGV
        part focoNorte : FocoIluminacion; // Foco delantero (Norte), apertura 90-120 deg
        part focoSur : FocoIluminacion;   // Foco trasero (Sur), apertura 90-120 deg
        part focoEste : FocoIluminacion;  // Foco lateral derecho (Este), apertura 90-120 deg
        part focoOeste : FocoIluminacion; // Foco lateral izquierdo (Oeste), apertura 90-120 deg

        // Puertos externos hacia la plataforma UGV, control y alimentacion
        port powerInput : ElectricalPowerPort;
        port entradaIntensidad : ~PuertoIntensidadIluminacion; // Recepcion de intensidad ROS2 desde SistemaControl

        // Distribucion interna de alimentacion electrica y consigna ROS2 de intensidad a los 4 focos
        connection c_pwr_norte connect powerInput to focoNorte.powerInput;
        connection c_pwr_sur connect powerInput to focoSur.powerInput;
        connection c_pwr_este connect powerInput to focoEste.powerInput;
        connection c_pwr_oeste connect powerInput to focoOeste.powerInput;

        binding c_int_norte bind focoNorte.entradaIntensidad = entradaIntensidad;
        binding c_int_sur bind focoSur.entradaIntensidad = entradaIntensidad;
        binding c_int_este bind focoEste.entradaIntensidad = entradaIntensidad;
        binding c_int_oeste bind focoOeste.entradaIntensidad = entradaIntensidad;

        // Accion local de iluminacion perimetral 360 grados
        perform action iluminar360Grados : Iluminar360Grados;

        // Satisfaccion formal de requisitos (unica en el modelo)
        satisfy requirement : ReqConscienciaSituacionalIluminacion360;
        satisfy SR_ILU_01;
        satisfy SR_ILU_02;
    }
}
