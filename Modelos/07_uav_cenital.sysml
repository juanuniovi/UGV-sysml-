package SubsistemaUAVCenital {
    doc /* Subsistema UAV Cenital: dron con cable umbilical desacoplable, camara EO/IR y antena/rele BLOS (Anexo I §1.3, §6, RGEN-05, RLT1-13 CP-09, ROPE-03, ROPE-04, RSW-07, apoyo a RCOM-02) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- 1. Partes Internas del Dron ---
    part def SistemaRotoresUAV {
        doc /* Grupo motor-rotor multieje para despegue vertical, vuelo estacionario y seguimiento */
        port powerIn : ElectricalPowerPort;
        port cmdIn : DataBusPort;
    }

    part def BateriaEmbarcadaUAV {
        doc /* Bateria embarcada para vuelo libre TELEOPERADO y respaldo ante desconexion del cable */
        attribute capacidadWh : Energia;
        port powerIn : ElectricalPowerPort;
        port powerOut : ElectricalPowerPort;
        port avionicsOut : ElectricalPowerPort;
    }

    part def ControladorVueloUAV {
        doc /* Avionica de vuelo (modos TELEOPERADO y CAUTIVO VIRTUAL) y enrutado de datos con el UGV */
        port powerIn : ElectricalPowerPort;
        port motorCmd : DataBusPort;
        port ugvDataBus : DataBusPort;
        port videoBus : DataBusPort;
        port radioBus : DataBusPort;
    }

    // --- 2. Bloques Principales del Subsistema ---
    part def EstacionRecargaTechoUGV {
        doc /* Nido de amarre y recarga en techo del UGV compatible con CP-09 y carrete umbilical (RLT1-13, RGEN-05) */
        attribute soportaAnclajeYRecargaCP09 : Boolean = true;
        port chassisMount : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port dronDockMount : MechanicalMountPort;
        port powerOutCable : ElectricalPowerPort;
        port dataBusUGV : DataBusPort;
    }

    part def CableUmbilicalUAV {
        doc /* Cable umbilical retractil y desacoplable: transmite potencia continua y datos UGV-UAV para operar como antena/rele (ROPE-04) */
        attribute esDesacoplable : Boolean = true;
        attribute transmitePotenciaYDatos : Boolean = true;
        port powerIn : ElectricalPowerPort;
        port dataIn : DataBusPort;
        port powerOut : ElectricalPowerPort;
        port dataOut : DataBusPort;
    }

    part def DronAereoExploracion {
        doc /* Aeronave Clase I con propulsion, bateria y controlador de vuelo (TELEOPERADO y CAUTIVO VIRTUAL, ROPE-04) */
        attribute activableDesdeEquiposControl : Boolean = true;
        part rotores : SistemaRotoresUAV;
        part bateria : BateriaEmbarcadaUAV;
        part controladorVuelo : ControladorVueloUAV;

        port dockingMount : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;
        port gimbalMount : MechanicalMountPort;
        port payloadPowerOut : ElectricalPowerPort;
        port radioPowerOut : ElectricalPowerPort;
        port videoInBus : DataBusPort;
        port radioDataBus : DataBusPort;

        connection c_int_pwr_bat connect powerInput to bateria.powerIn;
        connection c_int_pwr_rot connect bateria.powerOut to rotores.powerIn;
        connection c_int_pwr_ctrl connect bateria.avionicsOut to controladorVuelo.powerIn;
        connection c_int_pwr_cam connect bateria.avionicsOut to payloadPowerOut;
        connection c_int_pwr_rad connect bateria.avionicsOut to radioPowerOut;
        connection c_int_cmd_rot connect controladorVuelo.motorCmd to rotores.cmdIn;
        connection c_int_bus_ugv connect dataBus to controladorVuelo.ugvDataBus;
        connection c_int_bus_vid connect videoInBus to controladorVuelo.videoBus;
        connection c_int_bus_rad connect controladorVuelo.radioBus to radioDataBus;
    }

    part def CamaraGiroestabilizadaOptica {
        doc /* Camara EO/IR estabilizada 3 ejes con video MPEG-TS + KLV cada <= 2 s segun STANAG 4609 (ROPE-03, RSW-07) */
        attribute formatoMPEGTS : Boolean = true;
        attribute incluyeKLV : Boolean = true;
        attribute cadenciaMaxKLVS : Tiempo = 2.0;
        port mountPort : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port videoDataOut : DataBusPort;
    }

    part def TranspondedorReleRadio {
        doc /* Antena y repetidor RF aereo embarcado para enlace BLOS en apoyo a RCOM-02 (Anexo I §1.3, §6) */
        attribute soportaReleAereoBLOS : Boolean = true;
        attribute soportaCOMSEC : Boolean = true;
        port rfPort : RFPort;
        port powerInput : ElectricalPowerPort;
        port dataBus : DataBusPort;
    }

    // --- 3. Requisitos Verificables ---
    requirement def ReqModosApoyoUAV {
        subject uav : UAVApoyoCenital;
        doc /* Modos TELEOPERADO (vuelo libre desacoplado) y CAUTIVO VIRTUAL (conectado/seguimiento al UGV) activables desde PMP/CPT (ROPE-04). */
        require constraint {
            uav.soportaModoTeleoperado and uav.soportaModoCautivoVirtual and
            uav.cableUmbilical.esDesacoplable and uav.dronAereoExploracion.activableDesdeEquiposControl
        }
    }

    requirement def ReqVideoAereoSTANAG4609 {
        subject uav : UAVApoyoCenital;
        doc /* Video aereo EO/IR en formato MPEG-TS con metadatos KLV <= 2 s conforme a STANAG 4609 (ROPE-03, RSW-07). */
        require constraint {
            uav.camaraGiroestabilizadaOptica.formatoMPEGTS and
            uav.camaraGiroestabilizadaOptica.incluyeKLV and
            uav.camaraGiroestabilizadaOptica.cadenciaMaxKLVS <= 2.0
        }
    }

    requirement def ReqCableYReleAereoUAV {
        subject uav : UAVApoyoCenital;
        doc /* Nido en techo CP-09 y cable umbilical de potencia/datos hacia el dron para operar como antena/rele BLOS (RGEN-05, RLT1-13 CP-09, apoyo RCOM-02). */
        require constraint {
            uav.estacionRecargaTechoUGV.soportaAnclajeYRecargaCP09 and
            uav.cableUmbilical.transmitePotenciaYDatos and
            uav.transpondedorReleRadio.soportaReleAereoBLOS and
            uav.transpondedorReleRadio.soportaCOMSEC
        }
    }

    requirement def ReqPresupuestoDisenoUAV {
        subject uav : UAVApoyoCenital;
        doc /* Requisito derivado de diseno interno (no fijado numericamente en el pliego): cotas de masa, cable umbilical, autonomia libre y alcance de rele. */
        require constraint {
            uav.masaTotalSubsistemaKg <= 50.0 and uav.autonomiaVueloLibreMin >= 30.0 and
            uav.longitudCableUmbilicalM >= 50.0 and uav.alcanceReleAereoKm >= 5.0
        }
    }

    // --- 4. Subsistema Principal: UAVApoyoCenital ---
    part def UAVApoyoCenital {
        doc /* UAV de Apoyo Cenital embarcado con cable umbilical desacoplable y antena/rele BLOS */
        attribute masaTotalSubsistemaKg : Masa;
        attribute autonomiaVueloLibreMin : Tiempo;
        attribute longitudCableUmbilicalM : Longitud;
        attribute alcanceReleAereoKm : Longitud;
        attribute potenciaRecargaWatts : Potencia;
        attribute soportaModoTeleoperado : Boolean = true;
        attribute soportaModoCautivoVirtual : Boolean = true;

        part estacionRecargaTechoUGV : EstacionRecargaTechoUGV;
        part cableUmbilical : CableUmbilicalUAV;
        part dronAereoExploracion : DronAereoExploracion;
        part camaraGiroestabilizadaOptica : CamaraGiroestabilizadaOptica;
        part transpondedorReleRadio : TranspondedorReleRadio;

        // Puertos de contorno preservados para SistemaUGV (09_sistema_ugv.sysml)
        port landingMount : MechanicalMountPort;
        port rechargePower : ElectricalPowerPort;
        port rfPortRelay : RFPort;

        // Conexiones internas: estacion -> cable umbilical -> dron -> camara y antena/rele
        connection c_uav_techo connect landingMount to estacionRecargaTechoUGV.chassisMount;
        connection c_uav_dock connect estacionRecargaTechoUGV.dronDockMount to dronAereoExploracion.dockingMount;
        connection c_uav_pwr_in connect rechargePower to estacionRecargaTechoUGV.powerInput;
        connection c_cable_nido_pwr connect estacionRecargaTechoUGV.powerOutCable to cableUmbilical.powerIn;
        connection c_cable_nido_data connect estacionRecargaTechoUGV.dataBusUGV to cableUmbilical.dataIn;
        connection c_cable_dron_pwr connect cableUmbilical.powerOut to dronAereoExploracion.powerInput;
        connection c_cable_dron_data connect cableUmbilical.dataOut to dronAereoExploracion.dataBus;
        connection c_dron_gimbal connect dronAereoExploracion.gimbalMount to camaraGiroestabilizadaOptica.mountPort;
        connection c_dron_cam_pwr connect dronAereoExploracion.payloadPowerOut to camaraGiroestabilizadaOptica.powerInput;
        connection c_dron_cam_vid connect camaraGiroestabilizadaOptica.videoDataOut to dronAereoExploracion.videoInBus;
        connection c_dron_ant_pwr connect dronAereoExploracion.radioPowerOut to transpondedorReleRadio.powerInput;
        connection c_dron_ant_data connect dronAereoExploracion.radioDataBus to transpondedorReleRadio.dataBus;
        connection c_uav_rf connect transpondedorReleRadio.rfPort to rfPortRelay;

        satisfy requirement : ReqModosApoyoUAV;
        satisfy requirement : ReqVideoAereoSTANAG4609;
        satisfy requirement : ReqCableYReleAereoUAV;
        satisfy requirement : ReqPresupuestoDisenoUAV;
    }
}
