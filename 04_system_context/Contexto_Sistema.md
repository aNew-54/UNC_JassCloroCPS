# C3 – Contexto del sistema (Perspectiva de Caja Negra)

## 1. Delimitación y frontera del Sistema de Interés (SoI)

De acuerdo con la metodología MagicGrid en perspectiva de Caja Negra, el sistema **JASS-Cloro-CPS** se modela como una **única entidad indivisible** que interactúa con su entorno exclusivamente a través de su frontera externa, sin descomponer su arquitectura interna (sensores, microcontroladores, actuadores, protocolos de red, servidores o bases de datos).

| Dentro de la frontera (SoI) | Fuera de la frontera (Entorno y externos) | Justificación de la delimitación |
|---|---|---|
| **JASS-Cloro-CPS** como unidad funcional integral responsable de: supervisar 6 variables del agua (nivel, cloro residual libre, turbidez, caudal de ingreso, temperatura y pH), regular automáticamente la cloración según caudal, proteger el reservorio ante agua turbia, emitir alertas locales/remotas, conservar registros trazables y operar sin conexión continua. | **Actores humanos e institucionales (C1):** Operador de la JASS (`ST-01`), Usuarios del caserío (`ST-02`), Consejo Directivo de la JASS (`ST-03`), Centro de Salud / autoridad sanitaria (`ST-04`), Área Técnica Municipal (`ST-05`) y Personal de soporte y mantenimiento (`ST-06`).<br>**Entorno físico e infraestructura externa:** Captación y agua cruda (`ENT-01`), Reservorio y red de distribución existentes (`ENT-02`), Insumo de cloro (`ENT-03`), Entorno solar (`ENT-04`) y Servicio externo de comunicación (`ENT-05`). | Las obras civiles existentes (captación, reservorio y red domiciliaria) pertenecen a la infraestructura previa de la JASS (`SUP-01`). La radiación solar (`SUP-02`), el insumo químico de cloro y las redes públicas de telecomunicación (`SUP-03`) son recursos o servicios externos de los cuales depende el SoI, pero cuyo suministro o administración queda fuera de su control de diseño. |

---

## 2. Entidades externas al sistema

### 2.1. Actores humanos e institucionales (trazados con C1)

| ID | Entidad externa | Tipo | Rol en el contexto del sistema |
|---|---|---|---|
| **ST-01** | Operador de la JASS | Primario | Interactúa en campo y a distancia: recarga el insumo de cloro, verifica mediciones, atiende alertas locales/remotas y realiza mantenimiento rutinario (`NE-01`, `NE-02`). |
| **ST-02** | Usuarios del caserío (población) | Primario | Beneficiarios finales que reciben agua clorada segura a través del reservorio y la red de distribución existente, sin operar directamente interfaces digitales del SoI (`NE-03`). |
| **ST-03** | Consejo Directivo de la JASS | Primario | Consulta reportes consolidados de consumo de agua y gasto de cloro para planificar compras de insumos y mantenimiento (`NE-04`). |
| **ST-04** | Centro de Salud / autoridad sanitaria | Secundario | Recibe avisos de incumplimiento sanitario y consulta registros históricos trazables para vigilancia de calidad del agua [1] (`NE-05`). |
| **ST-05** | Área Técnica Municipal (ATM) | Secundario | Consulta indicadores consolidados de operación y calidad para brindar asistencia técnica distrital [2] (`NE-06`). |
| **ST-06** | Personal de soporte y mantenimiento | Secundario | Diagnostica interrupciones del servicio, verifica la continuidad de datos locales y ejecuta mantenimiento técnico (`NE-07`). |

### 2.2. Entidades físicas, insumos e infraestructura externa

| ID | Entidad externa | Naturaleza | Rol en el contexto del sistema |
|---|---|---|---|
| **ENT-01** | Captación y agua cruda | Entorno hídrico | Provee el flujo de agua cruda desde la fuente hacia el punto de ingreso del reservorio con caudal y turbidez variables (`SUP-01`). |
| **ENT-02** | Reservorio y red de distribución | Infraestructura hídrica | Almacena el agua tratada por el SoI y la distribuye hacia las viviendas del caserío (`SUP-01`). |
| **ENT-03** | Insumo de cloro | Suministro químico | Provee la solución clorante externa que el SoI dosifica proporcionalmente al caudal para mantener el rango sanitario de 0.5 a 1.0 mg/L [1], [3]. |
| **ENT-04** | Entorno solar | Fuente energética | Suministra energía solar externa para garantizar la operación autónoma en zonas rurales sin red eléctrica confiable (`SUP-02`). |
| **ENT-05** | Servicio externo de comunicación | Infraestructura de red | Provee el canal externo (de disponibilidad intermitente en zona rural) para transmitir alertas remotas, reportes e históricos sincronizados (`SUP-03`). |

---

## 3. Interacciones y flujos que cruzan la frontera

El catálogo completo se encuentra estructurado en `04_system_context/01_flujos_contexto.csv` y modelado formalmente en `07_sysml/C3_contexto.sysml`.

| ID | Origen | Destino | Tipo | Descripción del intercambio | Necesidad |
|---|---|---|---|---|---|
| **FL-01** | `ENT-01` Captación y agua cruda | `JASS-Cloro-CPS` | Materia | Ingreso de agua cruda con caudal, nivel, temperatura, pH y turbidez variables. | `NE-01`, `NE-02` |
| **FL-02** | `ENT-03` Insumo de cloro | `JASS-Cloro-CPS` | Materia | Suministro de solución clorante disponible para dosificación automática. | `NE-01`, `NE-04` |
| **FL-03** | `JASS-Cloro-CPS` | `ENT-02` Reservorio y red | Materia | Entrega de agua clorada en rango sanitario (0.5–1.0 mg/L) y desvío/protección ante agua turbia (> 5 UNT). | `NE-01`, `NE-03` |
| **FL-04** | `ENT-02` Reservorio y red | `ST-02` Usuarios del caserío | Materia | Provisión domiciliaria de agua segura para consumo humano mediante la red existente. | `NE-03` |
| **FL-05** | `ENT-04` Entorno solar | `JASS-Cloro-CPS` | Energía | Aporte de radiación solar para alimentación eléctrica autónoma continua del sistema. | `NE-07` |
| **FL-06** | `ST-01` Operador de la JASS | `JASS-Cloro-CPS` | Información | Registro de recarga de cloro, verificación de lecturas, reconocimiento de alertas y mantenimiento rutinario. | `NE-01`, `NE-02` |
| **FL-07** | `ST-03` Consejo Directivo | `JASS-Cloro-CPS` | Información | Solicitud de reportes de consumo de agua y gasto de insumo de cloro por periodo. | `NE-04` |
| **FL-08** | `ST-04` Centro de Salud | `JASS-Cloro-CPS` | Información | Consulta y auditoría de registros históricos trazables de calidad del agua. | `NE-05` |
| **FL-09** | `ST-05` ATM | `JASS-Cloro-CPS` | Información | Solicitud de indicadores consolidados de operación y calidad del agua de la JASS. | `NE-06` |
| **FL-10** | `ST-06` Personal de soporte | `JASS-Cloro-CPS` | Información | Consultas de diagnóstico técnico, revisión de logs de interrupción y calibración. | `NE-07` |
| **FL-11** | `JASS-Cloro-CPS` | `ST-01` Operador de la JASS | Información | Estado del reservorio y alertas locales/remotas ante cloro fuera de rango, agua turbia o nivel bajo. | `NE-02` |
| **FL-12** | `JASS-Cloro-CPS` | `ST-03` Consejo Directivo | Información | Reportes periódicos de consumo hídrico y gasto de cloro para planificación de compras. | `NE-04` |
| **FL-13** | `JASS-Cloro-CPS` | `ST-04` Centro de Salud | Información | Avisos de incumplimiento sanitario e históricos trazables de cloro residual y turbidez. | `NE-05` |
| **FL-14** | `JASS-Cloro-CPS` | `ST-05` ATM | Información | Indicadores consolidados de continuidad operativa y calidad del agua para asistencia técnica. | `NE-06` |
| **FL-15** | `JASS-Cloro-CPS` | `ST-06` Personal de soporte | Información | Diagnóstico de fallas, eventos de corte eléctrico/red y datos locales retenidos sin pérdida. | `NE-07` |
| **FL-16A** | `JASS-Cloro-CPS` | `ENT-05` Servicio comunicación | Información | Envío de tramas de telemetría, alertas remotas y registros históricos sincronizados tras cortes de enlace. | `NE-02`, `NE-05`, `NE-06`, `NE-07` |
| **FL-16B** | `ENT-05` Servicio comunicación | `JASS-Cloro-CPS` | Información | Estado de disponibilidad de enlace y confirmaciones (ACK) de recepción de datos sincronizados. | `NE-07` |

---

## 4. Referencias

[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.

[4] E. A. Lee y S. A. Seshia, *Introduction to Embedded Systems: A Cyber-Physical Systems Approach*, 2.ª ed. Cambridge, MA, EE. UU.: MIT Press, 2017.