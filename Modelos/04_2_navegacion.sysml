package SubsistemaNavegacion {
    doc /* Subsistema 4.2 de Navegacion, Percepcion y Deteccion de Obstaculos (RNAV-01, ROPE-06, RGEN-09, RGEN-20, RGEN-22) */
    private import ScalarValues::*;
    private import TiposBase::*;

    // --- Modos de Deteccion de Obstaculos (RGEN-09) ---
    enum def ModoDeteccionObstaculos {
        doc /* Modos de deteccion del UGV: NORMAL (radiantes + no radiantes) o SIGILOSO (solo no radiantes) */
        enum NORMAL;
        enum SIGILOSO;
    }

    // --- Items de Informacion Sensorial y Control de Emision (RGEN-09) ---
    item def DatosLidar {
        doc /* Nube de puntos 3D y mapa 360 grados procedente de LiDAR 3D superior (tecnologia radiante, RGEN-09) */
        attribute coberturaHorizontalDeg : Real;
        attribute resolucionAngularDeg : Real;
        attribute frecuenciaBarridoHz : Real;
        attribute incluyeMapa3D : Boolean;
    }

    item def DatosRadar {
        doc /* Detecciones 4D (distancia, acimut, elevacion y velocidad radial Doppler) procedentes de radares 4D (tecnologia radiante, RGEN-09) */
        attribute distanciaMetros : Longitud;
        attribute acimutDeg : Real;
        attribute elevacionDeg : Real;
        attribute velocidadRadialMs : Velocidad;
    }

    item def DatosVideoCamaras {
        doc /* Imagenes opticas, de profundidad y termicas procedentes de las camaras del UGV con formato tipado (RGEN-09, RGEN-22) */
        attribute resolucionHorizontalPx : Integer;
        attribute resolucionVerticalPx : Integer;
        attribute tasaCuadrosHz : Real;
        attribute incluyeProfundidad : Boolean;
        attribute espectro : String;
    }

    item def MapaObstaculosDetectados {
        doc /* Obstaculos estaticos y dinamicos fusionados para la navegacion autonoma y evasion (RGEN-09, ROPE-06) */
    }

    item def ComandoModoDeteccion {
        doc /* Orden de conmutacion entre modo de deteccion NORMAL y SIGILOSO desde Equipos de Control via SubsistemaControl (RGEN-09) */
        attribute modoObjetivo : ModoDeteccionObstaculos;
    }

    item def ControlEmisionSigilosoNormal {
        doc /* Senal de control de emision hacia sensores radiantes LiDAR y radar conmutando entre modo NORMAL y SIGILOSO (RGEN-09) */
        attribute emitir : Boolean;
    }

    item def DatosEstadoRodaje {
        doc /* Informacion en tiempo real del estado del tren de rodaje adquirida por transductores de contacto y dinamicos (RGEN-22) */
    }

    // --- Definiciones de Puertos con Flujo de Items (RGEN-09, RNAV-01) ---
    port def PuertoDatosLidar {
        doc /* Puerto de salida de datos LiDAR hacia fusion de obstaculos */
        out item datos : DatosLidar;
    }

    port def PuertoDatosRadar {
        doc /* Puerto de salida de datos radar hacia fusion de obstaculos */
        out item datos : DatosRadar;
    }

    port def PuertoVideoOptico {
        doc /* Puerto de flujo de video optico o termico hacia el modulo de deteccion y evasion */
        out item fotogramas : DatosVideoCamaras;
    }

    port def PuertoOdometriaVIO {
        doc /* Puerto de estimacion de posicion inercial y visual en entorno GNSS denegado (RNAV-01) */
        out posEstimada : Real;
    }

    port def PuertoMapaObstaculos {
        doc /* Puerto de entrega del mapa de obstaculos estaticos y dinamicos hacia el Subsistema de Control */
        out item mapa : MapaObstaculosDetectados;
    }

    port def PuertoComandoModoDeteccion {
        doc /* Puerto para transmitir la orden de modo de deteccion NORMAL o SIGILOSO (RGEN-09) */
        out item comando : ComandoModoDeteccion;
    }

    // --- Definiciones de Partes Internas del Subsistema 4.2 de Navegacion ---
    part def SensorLidar {
        doc /* Bloque conceptual de Fase 1 para sensor LiDAR de tecnologia radiante (RGEN-09) */
        attribute emisionActiva : Boolean;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceDeteccionMetros : Longitud;
        attribute frecuenciaMuestreoHz : Real;
        port puertoLidar : PuertoDatosLidar;
        port controlModoDeteccion : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    part def SensorLidar3D {
        doc /* LiDAR 3D ubicado en la parte superior del UGV para generar mapas 360 grados, desactivable en modo SIGILOSO (RGEN-09, ROPE-06) */
        attribute emisionActiva : Boolean;
        attribute ubicacion : String = "superior";
        attribute coberturaHorizontalDeg : Real = 360.0;
        attribute generaMapa3D : Boolean = true;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceDeteccionMetros : Longitud = 100.0;
        attribute frecuenciaMuestreoHz : Real = 10.0;
        port puertoLidar : PuertoDatosLidar;
        port controlModoDeteccion : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    dependency from SensorLidar3D to SensorLidar; // procede de

    part def SensorRadar {
        doc /* Bloque conceptual de Fase 1 para sensor radar de tecnologia radiante (RGEN-09) */
        attribute emisionActiva : Boolean;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceDeteccionMetros : Longitud;
        port puertoRadar : PuertoDatosRadar;
        port controlModoDeteccion : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    part def SensorRadar4D {
        doc /* Radar 4D (distancia, acimut, elevacion y velocidad radial Doppler) desactivable en modo SIGILOSO (RGEN-09, ROPE-06) */
        attribute emisionActiva : Boolean;
        attribute mideVelocidadDoppler : Boolean = true;
        attribute mideElevacion : Boolean = true;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceDeteccionMetros : Longitud = 120.0;
        attribute frecuenciaActualizacionHz : Real = 20.0;
        port puertoRadar : PuertoDatosRadar;
        port controlModoDeteccion : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    dependency from SensorRadar4D to SensorRadar; // procede de

    part def CamarasOpticas360 {
        doc /* Bloque conceptual de Fase 1 para cobertura optica 360 grados con vision de profundidad (RGEN-20, RGEN-22) */
        attribute visionProfundidad360 : Boolean;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute anguloCoberturaDeg : Real = 360.0;
        attribute alcanceProfundidadMetros : Longitud;
        port puertoVideo : PuertoVideoOptico;
        port salidaVideoComms : DataBusPort;
    }

    part def CamaraOpticaEsquina {
        doc /* Camara optica normal con percepcion de profundidad ubicada en una esquina del UGV; cuatro unidades cubren 360 grados (RGEN-20, RGEN-22) */
        attribute visionProfundidad : Boolean = true;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute anguloCoberturaHorizontalDeg : Real = 90.0;
        attribute alcanceProfundidadMetros : Longitud = 15.0;
        attribute tasaCuadrosHz : Real = 30.0;
        port puertoVideo : PuertoVideoOptico;
        port salidaVideoComms : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    dependency from CamaraOpticaEsquina to CamarasOpticas360; // procede de

    part def CamaraLateralImplementos {
        doc /* Camara lateral independiente que proporciona informacion de los implementos y vision lateral del estado del UGV (RGEN-22) */
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute tasaCuadrosHz : Real = 30.0;
        port puertoVideo : PuertoVideoOptico;
        port salidaVideoComms : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    part def CamaraTermicaNocturna {
        doc /* Camara termica e infrarroja para vision nocturna que tiene como objetivo identificar puntos calientes (RGEN-22) */
        attribute identificaPuntosCalientes : Boolean = true;
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute alcanceDeteccionMetros : Longitud = 150.0;
        attribute tasaCuadrosHz : Real = 30.0;
        port puertoVideo : PuertoVideoOptico;
        port salidaVideoComms : DataBusPort;
        port powerInput : ElectricalPowerPort;
    }

    part def TransductoresContactoDinamicos {
        doc /* Sensores fisicos de transductores de contacto y dinamicos que proporcionan informacion en tiempo real del estado del tren de rodaje (RGEN-22) */
        port salidaEstadoRodaje : DataBusPort;
    }

    part def SubsistemaCamaras {
        doc /* Arquitectura logica de 8 camaras: 4 opticas en esquina para vision 360 en profundidad, 2 laterales de supervision y 2 termicas delantera/trasera (RGEN-20, RGEN-22) */
        attribute numCamarasOpticasEsquina : Integer = 4;
        attribute numCamarasLaterales : Integer = 2;
        attribute numCamarasTermicas : Integer = 2;
        attribute coberturaOpticaTotalDeg : Real = 360.0;
        attribute alcanceProfundidadMinMetros : Longitud = 15.0;
        attribute alcanceTermicoMinMetros : Longitud = 150.0;
        attribute masaTotalKg : Masa;
        attribute potenciaTotalWatts : Potencia;

        part camaraEsquinaDelanteraIzquierda : CamaraOpticaEsquina; // Esquina delantera izquierda para vision 360 en profundidad (RGEN-20, RGEN-22)
        part camaraEsquinaDelanteraDerecha : CamaraOpticaEsquina;   // Esquina delantera derecha para vision 360 en profundidad (RGEN-20, RGEN-22)
        part camaraEsquinaTraseraIzquierda : CamaraOpticaEsquina;   // Esquina trasera izquierda para vision 360 en profundidad (RGEN-20, RGEN-22)
        part camaraEsquinaTraseraDerecha : CamaraOpticaEsquina;     // Esquina trasera derecha para vision 360 en profundidad (RGEN-20, RGEN-22)
        part camaraLateralIzquierda : CamaraLateralImplementos;     // Vision lateral izquierda e implementos (RGEN-22)
        part camaraLateralDerecha : CamaraLateralImplementos;       // Vision lateral derecha e implementos (RGEN-22)
        part camaraTermicaDelantera : CamaraTermicaNocturna;        // Vision nocturna delantera e identificacion de puntos calientes (RGEN-22)
        part camaraTermicaTrasera : CamaraTermicaNocturna;          // Vision nocturna trasera e identificacion de puntos calientes (RGEN-22)

        port salidaOptica : PuertoVideoOptico;
        port salidaTermica : PuertoVideoOptico;
        port salidaVideoTeleoperacion : DataBusPort;
        port powerInput : ElectricalPowerPort;

        // Enlaces hacia el modulo de deteccion y evasion (exterior a camaras)
        binding c_esq_di_vision bind camaraEsquinaDelanteraIzquierda.puertoVideo = salidaOptica;
        binding c_esq_dd_vision bind camaraEsquinaDelanteraDerecha.puertoVideo = salidaOptica;
        binding c_esq_ti_vision bind camaraEsquinaTraseraIzquierda.puertoVideo = salidaOptica;
        binding c_esq_td_vision bind camaraEsquinaTraseraDerecha.puertoVideo = salidaOptica;
        binding c_lat_izq_vision bind camaraLateralIzquierda.puertoVideo = salidaOptica;
        binding c_lat_der_vision bind camaraLateralDerecha.puertoVideo = salidaOptica;
        binding c_termica_del_vision bind camaraTermicaDelantera.puertoVideo = salidaTermica;
        binding c_termica_tras_vision bind camaraTermicaTrasera.puertoVideo = salidaTermica;

        // Concentracion de toda la informacion de video hacia el puerto de teleoperacion para Comunicaciones (RGEN-22)
        connection c_video_esq_di_comms connect camaraEsquinaDelanteraIzquierda.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_esq_dd_comms connect camaraEsquinaDelanteraDerecha.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_esq_ti_comms connect camaraEsquinaTraseraIzquierda.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_esq_td_comms connect camaraEsquinaTraseraDerecha.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_izq_comms connect camaraLateralIzquierda.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_der_comms connect camaraLateralDerecha.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_termica_del_comms connect camaraTermicaDelantera.salidaVideoComms to salidaVideoTeleoperacion;
        connection c_video_termica_tras_comms connect camaraTermicaTrasera.salidaVideoComms to salidaVideoTeleoperacion;

        // Distribucion de alimentacion electrica a las 8 camaras
        connection c_pwr_esq_di connect powerInput to camaraEsquinaDelanteraIzquierda.powerInput;
        connection c_pwr_esq_dd connect powerInput to camaraEsquinaDelanteraDerecha.powerInput;
        connection c_pwr_esq_ti connect powerInput to camaraEsquinaTraseraIzquierda.powerInput;
        connection c_pwr_esq_td connect powerInput to camaraEsquinaTraseraDerecha.powerInput;
        connection c_pwr_lat_izq connect powerInput to camaraLateralIzquierda.powerInput;
        connection c_pwr_lat_der connect powerInput to camaraLateralDerecha.powerInput;
        connection c_pwr_term_del connect powerInput to camaraTermicaDelantera.powerInput;
        connection c_pwr_term_tras connect powerInput to camaraTermicaTrasera.powerInput;

        // Satisfaccion unica de requisitos de sistema de Fase de Solucion
        satisfy SR_CAM_01;
        satisfy SR_CAM_02;
        satisfy SR_CAM_03;
    }

    part def SubsistemaSensores {
        doc /* Arquitectura logica de sensores: 1 LiDAR 3D superior (mapas 360), 2 radares 4D (delantero y trasero) y transductores de rodaje (RGEN-09, ROPE-06, RGEN-22) */
        attribute numLidars3D : Integer = 1;
        attribute numRadares4D : Integer = 2;
        attribute coberturaLidarHorizontalDeg : Real = 360.0;
        attribute percepcion4DActiva : Boolean = true;
        attribute alcanceLidarMinMetros : Longitud = 100.0;
        attribute alcanceRadarMinMetros : Longitud = 120.0;
        attribute soportaInhibicionSigilosa : Boolean = true;

        part lidar3DSuperior : SensorLidar3D;                      // LiDAR 3D en la parte superior para mapas 360 (RGEN-09, ROPE-06)
        part radar4DDelantero : SensorRadar4D;                      // Radar 4D delantero desactivable en modo sigiloso (RGEN-09)
        part radar4DTrasero : SensorRadar4D;                        // Radar 4D trasero desactivable en modo sigiloso (RGEN-09)
        part transductoresRodaje : TransductoresContactoDinamicos;  // Supervision en tiempo real del estado del tren de rodaje (RGEN-22)

        port salidaLidar : PuertoDatosLidar;
        port salidaRadar : PuertoDatosRadar;
        port controlModoDeteccion : DataBusPort;
        port salidaEstadoRodaje : DataBusPort;
        port powerInput : ElectricalPowerPort;

        // Enlaces de salida de percepcion radiante y estado de rodaje
        binding c_lidar_out bind lidar3DSuperior.puertoLidar = salidaLidar;
        binding c_radar_del_out bind radar4DDelantero.puertoRadar = salidaRadar;
        binding c_radar_tras_out bind radar4DTrasero.puertoRadar = salidaRadar;
        connection c_rodaje_out connect transductoresRodaje.salidaEstadoRodaje to salidaEstadoRodaje;

        // Distribucion de la orden de apagado/encendido en modo sigiloso a LiDAR 3D y radares 4D (RGEN-09)
        connection c_modo_lidar connect controlModoDeteccion to lidar3DSuperior.controlModoDeteccion;
        connection c_modo_radar_del connect controlModoDeteccion to radar4DDelantero.controlModoDeteccion;
        connection c_modo_radar_tras connect controlModoDeteccion to radar4DTrasero.controlModoDeteccion;

        // Distribucion de alimentacion electrica a los sensores radiantes
        connection c_pwr_lidar connect powerInput to lidar3DSuperior.powerInput;
        connection c_pwr_radar_del connect powerInput to radar4DDelantero.powerInput;
        connection c_pwr_radar_tras connect powerInput to radar4DTrasero.powerInput;

        // Satisfaccion unica de requisitos de sistema de Fase de Solucion
        satisfy SR_SEN_01;
        satisfy SR_SEN_02;
        satisfy SR_SEN_03;
    }

    part def OdometriaVisualInercialVIO {
        doc /* Modulo de posicionamiento por odometria visual-inercial ante GNSS denegado (RNAV-01) */
        attribute masaKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute derivaPosicionPorcentaje : Real;
        attribute frecuenciaActualizacionHz : Real;
        port puertoOdometria : PuertoOdometriaVIO;
    }

    part def ModuloDeteccionEvasion {
        doc /* Fusiona datos de LiDAR, radar y camaras opticas y termica para obtener el mapa de obstaculos (RGEN-09, ROPE-06) */
        attribute modoDeteccionActual : ModoDeteccionObstaculos;
        attribute latenciaFusionMs : Real;
        attribute margenSeguridadObstaculoMetros : Longitud;
        port entradaLidar : ~PuertoDatosLidar;
        port entradaRadar : ~PuertoDatosRadar;
        port entradaOptica : ~PuertoVideoOptico;
        port entradaTermica : ~PuertoVideoOptico;
        port salidaObstaculos : PuertoMapaObstaculos;
    }

    // --- Acciones de Deteccion de Obstaculos y Gestion de Emision Radiante (RGEN-09) ---
    action def ConfigurarModoDeteccion {
        doc /* Activa o desactiva las tecnologias radiantes (LiDAR, radar) conmutando entre modo NORMAL y SIGILOSO (RGEN-09) */
        in comando : ComandoModoDeteccion;
        out modoActivo : ModoDeteccionObstaculos;
        out controlRadiante : ControlEmisionSigilosoNormal;

        action evaluarComandoModo { out modoSeleccionado : ModoDeteccionObstaculos; }
        action conmutarEmisionRadiante { out estadoRadiantes : Boolean; }
        first evaluarComandoModo then conmutarEmisionRadiante;
    }

    action def DetectarObstaculosNavegacion {
        doc /* Toma informacion de LiDAR, radar y camaras opticas/termica para detectar obstaculos estaticos y dinamicos (RGEN-09) */
        in datosLidar : DatosLidar[0..1];
        in datosRadar : DatosRadar[0..1];
        in datosCamaras : DatosVideoCamaras;
        in modoActual : ModoDeteccionObstaculos;
        out obstaculos : MapaObstaculosDetectados;

        action adquirirPercepcionRadiante { out deteccionActiva : Boolean; }
        action adquirirPercepcionCamaras { out deteccionPasiva : Boolean; }
        action fusionarObstaculosEstaticosDinamicos { out mapaActualizado : Boolean; }
        first adquirirPercepcionRadiante then adquirirPercepcionCamaras;
        first adquirirPercepcionCamaras then fusionarObstaculosEstaticosDinamicos;
    }

    requirement def ReqNavegacionGNSSDenegado {
        subject nav : SistemaNavegacion;
        doc /* Navegacion autonoma precisa ante inhibicion de senal satelital (RNAV-01). */
        require constraint { true }
    }

    requirement def ReqDeteccionObstaculosModoSigiloso {
        subject nav : SistemaNavegacion;
        doc /* Deteccion de obstaculos estaticos y dinamicos mediante tecnologias radiantes (LiDAR, radar) y no radiantes (camaras opticas y termica), con activacion/desactivacion de tecnologias radiantes entre modo NORMAL y SIGILOSO desde los Equipos de Control en cualquier Modo de Operacion (RGEN-09). */
        require constraint { true }
    }

    requirement def ReqConcienciaSituacionalVisionSensores {
        subject nav : SistemaNavegacion;
        doc /* El UGV dispondra de medios de captacion de imagen y sensores que aporten conciencia situacional, faciliten la teleoperacion y el trabajo con implementos, incluyendo visualizacion de implementos y estado del tren de rodaje mediante transductores de contacto y dinamicos, imagenes independientes de cada lateral, vision de profundidad en 360 grados y camara termica que identifique puntos calientes (RGEN-22). */
        require constraint { true }
    }

    requirement def ReqDeteccionEvasionObstaculos {
        subject nav : SistemaNavegacion;
        doc /* El sistema en su modo AUTONOMO debera tener la capacidad de "Detectar y Evadir" obstaculos estaticos y dinamicos, que se interpongan en la trayectoria del UGV, y lo debera realizar independientemente de si se encuentra en Modo de Deteccion NORMAL o SIGILOSO. Esto incluye recalcular trayectorias, dar marcha atras, volverse y buscar otras alternativas, etc. (ROPE-06). */
        require constraint { true }
    }

    // --- Definicion base local y requisitos verificables de Fase de Solucion (SR-CAM-*) ---
    requirement def SysReq {
        doc /* Definicion base local para requisitos de sistema verificables de Fase de Solucion */
        attribute pliego : String;
        attribute prioridad : String;
        attribute verificacion : String;
    }

    requirement <'SR-CAM-01'> SR_CAM_01 : SysReq {
        doc /* El subsistema de camaras shall adquirir una vision 360 grados en profundidad mediante 4 camaras opticas de esquina (Requisito derivado de diseno interno de solucion, alcance >= 15 m). */
        attribute :>> pliego = "RGEN-22";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject cam : SubsistemaCamaras;
        require constraint {
            cam.numCamarasOpticasEsquina == 4 and
            cam.coberturaOpticaTotalDeg >= 360.0 and
            cam.alcanceProfundidadMinMetros >= 15.0
        }
    }

    dependency from SR_CAM_01 to ReqConcienciaSituacionalVisionSensores; // derivado de
    dependency from SR_CAM_01 to CamarasOpticas360;                      // refina

    requirement <'SR-CAM-02'> SR_CAM_02 : SysReq {
        doc /* El subsistema de camaras shall disponer de 2 camaras termicas (delantera y trasera) con identificacion de puntos calientes a al menos 150 m (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "RGEN-22";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject cam : SubsistemaCamaras;
        require constraint {
            cam.numCamarasTermicas == 2 and
            cam.alcanceTermicoMinMetros >= 150.0
        }
    }

    dependency from SR_CAM_02 to ReqConcienciaSituacionalVisionSensores; // derivado de
    dependency from SR_CAM_02 to CamaraTermicaNocturna;                  // refina

    requirement <'SR-CAM-03'> SR_CAM_03 : SysReq {
        doc /* El subsistema de camaras shall integrar 2 camaras laterales independientes para supervision de implementos y flancos del UGV (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "RGEN-22";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "demostración";
        subject cam : SubsistemaCamaras;
        require constraint {
            cam.numCamarasLaterales == 2
        }
    }

    dependency from SR_CAM_03 to ReqConcienciaSituacionalVisionSensores; // derivado de
    dependency from SR_CAM_03 to CamaraLateralImplementos;              // refina

    // --- Requisitos verificables de Fase de Solucion para sensores radiantes (SR-SEN-*) ---
    requirement <'SR-SEN-01'> SR_SEN_01 : SysReq {
        doc /* El subsistema de sensores shall integrar 2 radares 4D (delantero y trasero) con deteccion de velocidad radial y alcance >= 120 m (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "ROPE-06";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject sen : SubsistemaSensores;
        require constraint {
            sen.numRadares4D == 2 and
            sen.percepcion4DActiva and
            sen.alcanceRadarMinMetros >= 120.0
        }
    }

    dependency from SR_SEN_01 to ReqDeteccionEvasionObstaculos; // derivado de
    dependency from SR_SEN_01 to SensorRadar;                   // refina

    requirement <'SR-SEN-02'> SR_SEN_02 : SysReq {
        doc /* El subsistema de sensores shall integrar 1 LiDAR 3D en posicion superior capaz de generar mapas 360 grados con alcance >= 100 m (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "ROPE-06";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "ensayo";
        subject sen : SubsistemaSensores;
        require constraint {
            sen.numLidars3D == 1 and
            sen.coberturaLidarHorizontalDeg >= 360.0 and
            sen.alcanceLidarMinMetros >= 100.0
        }
    }

    dependency from SR_SEN_02 to ReqDeteccionEvasionObstaculos; // derivado de
    dependency from SR_SEN_02 to SensorLidar;                   // refina

    requirement <'SR-SEN-03'> SR_SEN_03 : SysReq {
        doc /* El subsistema de sensores shall inhibir la emision radiante de los 2 radares 4D y del LiDAR 3D superior al recibir la orden de modo SIGILOSO (Requisito derivado de diseno interno de solucion). */
        attribute :>> pliego = "RGEN-09";
        attribute :>> prioridad = "must";
        attribute :>> verificacion = "demostración";
        subject sen : SubsistemaSensores;
        require constraint {
            sen.soportaInhibicionSigilosa
        }
    }

    dependency from SR_SEN_03 to ReqDeteccionObstaculosModoSigiloso; // derivado de
    dependency from SR_SEN_03 to SubsistemaSensores;                 // refina

    // --- Bloque Principal del Subsistema 4.2 de Navegacion ---
    part def SistemaNavegacion {
        doc /* Ensamblaje de las subpartes camaras y sensores, fusion de obstaculos y odometria VIO (RGEN-09, RNAV-01, ROPE-06, RGEN-20, RGEN-22) */
        attribute masaTotalKg : Masa;
        attribute potenciaConsumoWatts : Potencia;
        attribute modoDeteccionActual : ModoDeteccionObstaculos;
        attribute tecnologiasRadiantesActivas : Boolean;

        // Subpartes de camaras y sensores (RGEN-09, RGEN-20, RGEN-22)
        part camaras : SubsistemaCamaras;                             // Agrupa camaras 360 con profundidad, 2 laterales y termica de puntos calientes (RGEN-20, RGEN-22)
        part sensores : SubsistemaSensores;                           // Agrupa LiDAR, radar y transductores de contacto y dinamicos de rodaje (RGEN-09, RGEN-22)

        // Fusion de obstaculos y posicionamiento inercial-visual
        part moduloDeteccionEvasion : ModuloDeteccionEvasion;         // Detect & Avoid en tiempo real (ROPE-06, RGEN-09)
        part odometriaVisualInercialVIO : OdometriaVisualInercialVIO; // Posicionamiento en GNSS denegado (RNAV-01)

        // Puertos externos del subsistema hacia la plataforma UGV, Comunicaciones y el Subsistema 4.1 de Control
        port chassisMount : MechanicalMountPort;
        port powerInput : ElectricalPowerPort;
        port salidaObstaculos : PuertoMapaObstaculos;
        port salidaOdometria : PuertoOdometriaVIO;
        port entradaModoDeteccion : DataBusPort;
        port salidaVideoTeleoperacion : DataBusPort;
        port salidaEstadoRodaje : DataBusPort;

        // Conexiones internas desde sensores y camaras directamente hacia deteccion de obstaculos (RGEN-09, RGEN-22)
        connection c_lidar_deteccion connect sensores.salidaLidar to moduloDeteccionEvasion.entradaLidar;
        connection c_radar_deteccion connect sensores.salidaRadar to moduloDeteccionEvasion.entradaRadar;
        connection c_camaras_optica_deteccion connect camaras.salidaOptica to moduloDeteccionEvasion.entradaOptica;
        connection c_camaras_termica_deteccion connect camaras.salidaTermica to moduloDeteccionEvasion.entradaTermica;

        // Conexion de apagado/encendido de LiDAR y radar hacia la subparte sensores (RGEN-09)
        connection c_modo_sensores connect entradaModoDeteccion to sensores.controlModoDeteccion;

        // Conexion de alimentacion electrica hacia los subsistemas de camaras y sensores
        connection c_power_camaras connect powerInput to camaras.powerInput;
        connection c_power_sensores connect powerInput to sensores.powerInput;

        // Conexiones internas de video de camaras y estado de rodaje hacia los puertos de contorno para Comunicaciones (RGEN-22)
        connection c_video_teleop_interno connect camaras.salidaVideoTeleoperacion to salidaVideoTeleoperacion;
        connection c_estado_rodaje_interno connect sensores.salidaEstadoRodaje to salidaEstadoRodaje;

        // Conexiones internas hacia los puertos de contorno que enlazan con SubsistemaControl
        binding c_salida_obstaculos_interno bind moduloDeteccionEvasion.salidaObstaculos = salidaObstaculos;
        binding c_salida_vio_interno bind odometriaVisualInercialVIO.puertoOdometria = salidaOdometria;

        // Acciones locales de deteccion y gestion de modo de deteccion (RGEN-09)
        perform action configurarModoDeteccion : ConfigurarModoDeteccion;
        perform action detectarObstaculos : DetectarObstaculosNavegacion;

    }
}
