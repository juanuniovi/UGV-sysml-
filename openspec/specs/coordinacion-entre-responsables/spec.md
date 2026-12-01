# coordinacion-entre-responsables Specification

## Purpose
Reglas de coordinación entre los responsables de cada subsistema del modelo UGV para que los cambios en archivos ajenos se soliciten mediante *issue* al responsable en lugar de editarse directamente.

## Requirements

### Requirement: Identificación del responsable de cada archivo
El responsable de cada archivo de `Modelos/` y de su especificación en `openspec/specs/` SHALL determinarse a partir de la tabla oficial de responsables recogida en `AGENTS.md` (y mantenida en coherencia con los *issues* de GitHub del subsistema correspondiente). Si se crea un archivo nuevo que aún no figure en la tabla ni tenga *issue* asignado, el agente MUST preguntar al usuario antes de suponer quién es el responsable.

#### Scenario: Consulta de responsable en la tabla oficial
- **WHEN** un agente comprueba quién es el responsable de `Modelos/07_uav_cenital.sysml` o `Modelos/06_estaciones_control.sysml`
- **THEN** obtiene directamente de la tabla oficial en `AGENTS.md` el responsable vigente (`@PelayoPacheRodriguez` y `@juanuniovi`, respectivamente) sin ambigüedad

#### Scenario: Archivo sin responsable claro
- **WHEN** un agente necesita modificar un archivo cuyo subsistema no figura en la tabla oficial ni tiene *issue* asignado
- **THEN** pregunta al usuario quién es el responsable antes de editarlo o de redactar ningún *issue*

### Requirement: Cambios en archivos ajenos mediante issue
Un agente MUST NOT editar archivos cuyo responsable no sea el usuario con el que trabaja. Cuando su tarea requiera un cambio en un archivo ajeno, el agente SHALL redactar un *issue* dirigido al responsable que indique qué se necesita y en qué archivo, por qué, qué subsistema lo requiere y qué requisitos del pliego están implicados (o que se trata de un requisito derivado de diseño interno). El agente MUST NOT publicar el *issue* sin la confirmación del usuario.

#### Scenario: Necesidad de potencia de otro subsistema
- **WHEN** un agente que trabaja en Comunicaciones necesita que la Planta Motriz garantice una potencia de alimentación
- **THEN** no edita `03_planta_motriz.sysml`, redacta un *issue* para el responsable de la Planta Motriz con el consumo, la tensión y los modos de operación implicados, y lo publica solo tras la confirmación del usuario

### Requirement: Registro de dependencias externas en OpenSpec
Cuando un cambio OpenSpec dependa de un cambio en un archivo ajeno, `proposal.md` SHALL registrar la dependencia con el número de *issue* correspondiente y `tasks.md` MUST NOT incluir tareas que modifiquen ese archivo.

#### Scenario: Propuesta con dependencia abierta
- **WHEN** se redacta una propuesta cuya implementación completa requiere un dato que debe aportar otro subsistema
- **THEN** la propuesta cita el *issue* abierto como dependencia externa y sus tareas se limitan a los archivos del usuario

### Requirement: Archivos compartidos
Los archivos compartidos (`00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, la cabecera de `11_vistas.sysml`, `AGENTS.md` y `openspec/config.yaml`) SHALL mantenerse bajo responsabilidad colectiva del equipo sin coordinador de referencia individual, MUST NOT modificarse sin el acuerdo del equipo, y los cambios sobre ellos SHALL proponerse mediante *issue* o propuesta OpenSpec acordada.

#### Scenario: Necesidad de un tipo nuevo en TiposBase
- **WHEN** un subsistema necesita un tipo que no existe en `00_tipos_base.sysml`
- **THEN** el agente redacta un *issue* proponiendo el tipo y no edita `00_tipos_base.sysml` sin el acuerdo del equipo

#### Scenario: Consulta de responsabilidad sobre un archivo compartido
- **WHEN** se consulta la asignación oficial de `00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` o la cabecera de `11_vistas.sysml`
- **THEN** figura explícitamente como **Compartido (equipo)** sin coordinador de referencia individual

### Requirement: Excepciones a la coordinación por issue
Cada responsable SHALL poder editar y añadir sus propias vistas en `11_vistas.sysml`, usando nombres cualificados en `expose` sin añadir `import` a la cabecera. Un cambio en un archivo ajeno SHALL poder realizarse si su responsable lo autoriza por escrito en el *issue*, registrando esa autorización en `proposal.md`.

#### Scenario: Cambio autorizado por el responsable
- **WHEN** el responsable de un archivo escribe en el *issue* que autoriza a otra persona a realizar un cambio concreto
- **THEN** el cambio puede implementarse y `proposal.md` enlaza el *issue* como registro de la autorización

#### Scenario: Vista propia en el archivo de vistas
- **WHEN** un responsable añade una vista de su subsistema en `11_vistas.sysml`
- **THEN** la vista usa nombres cualificados en `expose` y no se modifica la cabecera ni las vistas de otros responsables

### Requirement: Tabla oficial de responsables de Modelos/*.sysml
El repositorio SHALL mantener una tabla oficial de responsables para los 15 archivos `.sysml` de `Modelos/` repartidos entre los 5 integrantes operativos (`@juanuniovi`, `@josescobedov`, `@cesarbobes`, `@EloySuarezCostales`, `@PelayoPacheRodriguez`) y los archivos compartidos del equipo, sincronizada entre `AGENTS.md`, `README.md`, `app.js` y `docs/app.js`.

#### Scenario: Asignación individual por subsistema
- **WHEN** se consulta el reparto oficial de los subsistemas individuales de `Modelos/`
- **THEN** corresponden `01_barcaza.sysml` y `02_tren_rodaje.sysml` a `@josescobedov`; `03_planta_motriz.sysml` a `@cesarbobes`; `04_1_control.sysml`, `04_2_navegacion.sysml` y `04_3_iluminacion.sysml` a `@EloySuarezCostales`; `05_comunicaciones.sysml` y `07_uav_cenital.sysml` a `@PelayoPacheRodriguez`; y `06_estaciones_control.sysml` y `08_cargas_pago.sysml` a `@juanuniovi`

#### Scenario: Sincronización entre documentos y panel web
- **WHEN** se compara la tabla oficial de `AGENTS.md` con `README.md`, `app.js` y `docs/app.js`
- **THEN** los 5 integrantes operativos, los 15 archivos de `Modelos/*.sysml` y sus responsables (o carácter compartido del equipo) coinciden exactamente en todos ellos
