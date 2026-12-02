package SubsistemaCargasPago {
    doc /* Cargas de pago modulares intercambiables sobre la barcaza (RGEN-28, RLT1-13) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Requisitos Trazables del Pliego Oficial ---
    requirement def ReqMasaMaximaModulo {
        subject modulo : CargaPagoModular;
        doc /* La masa de un modulo de carga de pago no superara 2000 kg, de modo que no exceda
               la capacidad de carga minima exigida a la plataforma (requisito derivado de RLT1-07). */
        require constraint { modulo.masaModuloKg <= 2000.0 }
    }

    requirement def ReqInterfazNormalizadaCargaPago {
        subject modulo : CargaPagoModular;
        doc /* Cada modulo de carga de pago se integrara de forma intercambiable en los Puntos de Interfaz accesibles del UGV mediante interfaces normalizadas de naturaleza mecanica, electrica, logica o cualquiera de sus combinaciones (RGEN-28). */
        require constraint {
            modulo.interfazNormalizadaRGEN28 and
            modulo.esIntercambiable
        }
    }

    requirement def ReqCompatibilidadPuntoInterfazSuperior {
        subject modulo : CargaPagoModular;
        doc /* Los modulos de carga de pago de la zona superior del vehiculo se acoplaran de forma alternativa en el Punto de Interfaz 2 (sensores/efectores, p. ej. CP-05 [OPCIONAL]) o en el Punto de Interfaz 3 (bahia de carga, p. ej. CP-07 y CP-08 [OPCIONALES]) (RLT1-13, Anexo I §3.2.2). */
        require constraint {
            modulo.puntoInterfazAsignado == 2 or
            modulo.puntoInterfazAsignado == 3
        }
    }

    // --- Definicion Base Abstracta ---
    abstract part def CargaPagoModular {
        doc /* Interfaz comun normalizada para modulos de carga de pago intercambiables sobre la zona superior del UGV (RGEN-28, RLT1-07 derivado, RLT1-13) */

        // Medidas de Eficacia (MoEs) comunes de carga de pago
        attribute masaModuloKg : Masa;
        attribute potenciaNominalWatts : Potencia;
        attribute tiempoIntercambioMin : Tiempo;

        // Atributos verificables de trazabilidad e interfaz
        attribute puntoInterfazAsignado : Integer;
        attribute identificadorCP : String;
        attribute interfazNormalizadaRGEN28 : Boolean;
        attribute esIntercambiable : Boolean;

        // Puertos de contorno hacia PlataformaUGV (09_sistema_ugv.sysml)
        port chassisMount : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;

        // Satisfaccion formal unica de requisitos de cargas de pago
        satisfy requirement : ReqMasaMaximaModulo;
        satisfy requirement : ReqInterfazNormalizadaCargaPago;
        satisfy requirement : ReqCompatibilidadPuntoInterfazSuperior;
    }

    // --- Modulo ISTAR: Reconocimiento e Inteligencia ---
    part def Modulo_ISTAR :> CargaPagoModular {
        doc /* Modulo de adquisicion de informacion optronico sobre mastil retractil para misiones ISTAR (UC-01; CP-05 [OPCIONAL], Punto de Interfaz 2, RLT1-13) */
        attribute :>> puntoInterfazAsignado = 2;
        attribute :>> identificadorCP = "CP-05";
        attribute alturaMastilMaxM : Longitud;
        attribute alcanceReconocimientoKm : Longitud;
    }

    // --- Modulo Logistico: Transporte de Carga en Convoy ---
    part def Modulo_Logistico :> CargaPagoModular {
        doc /* Modulo pasivo de transporte de equipos, materiales y viveres en bahia de carga (UC-02; CP-07 [OPCIONAL], Punto de Interfaz 3, RLT1-13) */
        attribute :>> puntoInterfazAsignado = 3;
        attribute :>> identificadorCP = "CP-07";
        attribute :>> potenciaNominalWatts = 0.0;
        attribute capacidadCargaUtilLogisticaKg : Masa;
        attribute volumenUtilM3 : Real;
    }

    // --- Modulo MEDEVAC: Evacuacion Sanitaria ---
    part def Modulo_MEDEVAC :> CargaPagoModular {
        doc /* Modulo de evacuacion de bajas y heridos mediante acople de camillas o celulas medicalizadas (UC-03; CP-08 [OPCIONAL], Punto de Interfaz 3, RLT1-13) */
        attribute :>> puntoInterfazAsignado = 3;
        attribute :>> identificadorCP = "CP-08";
        attribute capacidadBajas : Integer;
        attribute climatizacionActiva : Boolean;
    }
}
