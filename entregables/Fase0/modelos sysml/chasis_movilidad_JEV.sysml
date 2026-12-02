package ModeloInicialMovilidadJEV {
    doc /* Modelo SysML v2 introductorio de Fase 0 (Jose Escobedo - JEV): conjunto basico de chasis, suspension y ruedas */
    private import ScalarValues::*;

    port def PuertoMecanico {
        doc /* Enlace mecanico estructural entre componentes de movilidad */
        out attribute fuerzaN : Real;
    }

    port def PuertoEnergia {
        doc /* Suministro electrico hacia los motores de rueda */
        out attribute potenciaKW : Real;
    }

    part def ChasisBase {
        attribute masaKg : Real = 1800.0;
        port anclajeSuspension : PuertoMecanico;
    }

    part def Suspension {
        attribute despejeSueloMm : Real = 380.0;
        attribute masaKg : Real = 450.0;
        port anclajeChasis : ~PuertoMecanico;
        port soporteRuedas : PuertoMecanico;
    }

    part def RuedaMotorizada {
        attribute masaKg : Real = 120.0;
        attribute parNominalNm : Real = 950.0;
        port anclajeSuspension : ~PuertoMecanico;
        port entradaEnergia : ~PuertoEnergia;
    }

    requirement def ReqDespejeMinimo {
        subject susp : Suspension;
        doc /* La suspension debe garantizar una altura libre al suelo de al menos 350 mm (RLT1-05). */
        require constraint { susp.despejeSueloMm >= 350.0 }
    }

    action def Desplazarse {
        first start then impulsar;
        action impulsar;
        then frenar;
        action frenar;
        then done;
    }

    part def PlataformaMovilidadBasica {
        part chasis : ChasisBase;
        part suspension : Suspension;
        part ruedas : RuedaMotorizada[4];

        connection c_chasis_susp connect chasis.anclajeSuspension to suspension.anclajeChasis;
        connection c_susp_ruedas connect suspension.soporteRuedas to ruedas.anclajeSuspension;

        perform action desplazarse : Desplazarse;
        satisfy requirement : ReqDespejeMinimo by suspension;
    }
}
