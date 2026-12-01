package ComportamientoUGV {
    doc /* Maquinas de estados de los modos operacionales y ejes ortogonales del UGV (Anexo I §1.5, ROPE-01, ROPE-07, RGEN-09, RGEN-13, RCOM-03, RPVyA-01) */

    // --- 1. Modos de Operacion del Ciclo de Mision (ROPE-01, ROPE-07, RPVyA-01) ---
    state def ModosOperacionUGVStateMachine {
        doc /* Estados operativos principales del ciclo de mision: Apagado, Fuera de Linea, Teleoperado y Autonomo */

        entry; then Apagado;

        state Apagado {
            doc /* UGV totalmente apagado: arquitectura, software y comunicaciones inactivos (Anexo I §1.5) */
        }
        transition arrancarFueraDeLinea
            first Apagado
            then ModoFueraDeLinea;

        state ModoFueraDeLinea {
            doc /* Planeamiento de misiones, chequeos, mantenimiento de 1er escalon, transporte y descarga de datos (ROPE-01.c, ROPE-07.a/c) */
        }
        transition apagarSistema
            first ModoFueraDeLinea
            then Apagado;
        transition iniciarTeleoperacion
            first ModoFueraDeLinea
            then ModoTeleoperado;
        transition iniciarAutonomia
            first ModoFueraDeLinea
            then ModoAutonomo;

        state ModoTeleoperado {
            doc /* Conduccion remota directa desde Puesto de Mando Portable (PMP) o Consola CPT (ROPE-01.a, ROPE-02, ROPE-03) */
        }
        transition activarAutonomia
            first ModoTeleoperado
            then ModoAutonomo;
        transition finalizarDesdeTeleoperado
            first ModoTeleoperado
            then ModoFueraDeLinea;

        state ModoAutonomo {
            doc /* Navegacion autonoma supervisada con 5 submodos y Detect & Avoid activo (ROPE-01.b, ROPE-05, ROPE-06) */
        }
        transition retornarTeleoperacion
            first ModoAutonomo
            then ModoTeleoperado;
        transition finalizarDesdeAutonomo
            first ModoAutonomo
            then ModoFueraDeLinea;
    }

    // --- 2. Eje Ortogonal: Modo de Deteccion de Obstaculos (RGEN-09, RPVyA-01) ---
    state def ModoDeteccionStateMachine {
        doc /* Conmutacion independiente entre deteccion con sensores radiantes activos (NORMAL) o apagados (SIGILOSO), activa en cualquier modo operativo (RGEN-09) */

        entry; then NORMAL;

        state NORMAL {
            doc /* Sensores radiantes (LiDAR, radar) y pasivos (camaras) activos */
        }
        transition activarDeteccionSigilosa
            first NORMAL
            then SIGILOSO;

        state SIGILOSO {
            doc /* Sensores radiantes apagados; deteccion mediante tecnologias no radiantes pasivas */
        }
        transition restaurarDeteccionNormal
            first SIGILOSO
            then NORMAL;
    }

    // --- 3. Eje Ortogonal: Modo de Propulsion (RGEN-11, RGEN-13) ---
    state def ModoPropulsionStateMachine {
        doc /* Conmutacion independiente entre propulsion hibrida (biocombustible + baterias) y modo puramente electrico de baja firma termica y acustica (RGEN-11, RGEN-13) */

        entry; then HIBRIDO;

        state HIBRIDO {
            doc /* Motor de combustion biocombustible 100 %, generador y baterias activos (RGEN-11, RGEN-14) */
        }
        transition activarElectricoSigiloso
            first HIBRIDO
            then ELECTRICO_SIGILOSO;

        state ELECTRICO_SIGILOSO {
            doc /* Motor de combustion apagado; traccion exclusivamente electrica por baterias (RGEN-13, RGEN-15) */
        }
        transition restaurarHibrido
            first ELECTRICO_SIGILOSO
            then HIBRIDO;
    }

    // --- 4. Eje Ortogonal: Modo de Aseguramiento de Comunicaciones (RCOM-03, RCOM-04, RPVyA-01) ---
    state def ModoAseguramientoCommsStateMachine {
        doc /* Gestion del estado de las comunicaciones: NORMAL o DEGRADADO con auto-recuperacion en teleoperacion y continuidad de mision en autonomo (RCOM-03, RCOM-04) */

        entry; then NORMAL;

        state NORMAL {
            doc /* Enlace LOS/BLOS operativo con la estacion de control */
        }
        transition detectarDegradacionEnlace
            first NORMAL
            then DEGRADADO;

        state DEGRADADO {
            doc /* Perdida o perturbacion del enlace: auto-recuperacion en teleoperacion o continuidad programada en modo autonomo (RCOM-04) */
        }
        transition recuperarEnlaceNormal
            first DEGRADADO
            then NORMAL;
    }
}
