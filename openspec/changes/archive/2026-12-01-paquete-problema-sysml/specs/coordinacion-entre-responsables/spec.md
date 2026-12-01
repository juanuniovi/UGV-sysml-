# Spec Delta: coordinacion-entre-responsables

## MODIFIED Requirements

### Requirement: Archivos compartidos
Los archivos compartidos (`00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml`, la cabecera de `11_vistas.sysml`, `AGENTS.md` y `openspec/config.yaml`) SHALL mantenerse bajo responsabilidad colectiva del equipo sin coordinador de referencia individual, MUST NOT modificarse sin el acuerdo del equipo, y los cambios sobre ellos SHALL proponerse mediante *issue* o propuesta OpenSpec acordada.

#### Scenario: Necesidad de un tipo nuevo en TiposBase
- **WHEN** un subsistema necesita un tipo que no existe en `00_tipos_base.sysml`
- **THEN** el agente redacta un *issue* proponiendo el tipo y no edita `00_tipos_base.sysml` sin el acuerdo del equipo

#### Scenario: Consulta de responsabilidad sobre un archivo compartido
- **WHEN** se consulta la asignación oficial de `00_tipos_base.sysml`, `00_problema.sysml`, `09_sistema_ugv.sysml`, `10_comportamiento.sysml` o la cabecera de `11_vistas.sysml`
- **THEN** figura explícitamente como **Compartido (equipo)** sin coordinador de referencia individual

### Requirement: Tabla oficial de responsables de Modelos/*.sysml
El repositorio SHALL mantener una tabla oficial de responsables para los 15 archivos `.sysml` de `Modelos/` repartidos entre los 5 integrantes operativos (`@juanuniovi`, `@josescobedov`, `@cesarbobes`, `@EloySuarezCostales`, `@PelayoPacheRodriguez`) y los archivos compartidos del equipo, sincronizada entre `AGENTS.md`, `README.md`, `app.js` y `docs/app.js`.

#### Scenario: Asignación individual por subsistema
- **WHEN** se consulta el reparto oficial de los subsistemas individuales de `Modelos/`
- **THEN** corresponden `01_barcaza.sysml` y `02_tren_rodaje.sysml` a `@josescobedov`; `03_planta_motriz.sysml` a `@cesarbobes`; `04_1_control.sysml`, `04_2_navegacion.sysml` y `04_3_iluminacion.sysml` a `@EloySuarezCostales`; `05_comunicaciones.sysml` y `07_uav_cenital.sysml` a `@PelayoPacheRodriguez`; y `06_estaciones_control.sysml` y `08_cargas_pago.sysml` a `@juanuniovi`

#### Scenario: Sincronización entre documentos y panel web
- **WHEN** se compara la tabla oficial de `AGENTS.md` con `README.md`, `app.js` y `docs/app.js`
- **THEN** los 5 integrantes operativos, los 15 archivos de `Modelos/*.sysml` y sus responsables (o carácter compartido del equipo) coinciden exactamente en todos ellos
