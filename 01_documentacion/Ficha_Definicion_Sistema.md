# Ficha de definición del sistema – JASS-Cloro-CPS

## 0. Identificación

| Campo | Valor |
|---|---|
| Sistema | JASS-Cloro-CPS: cloración automatizada de agua potable rural |
| Repositorio | https://github.com/aNew-54/UNC_JassCloroCPS |
| Curso / Unidad | Sistemas Complejos (UNC 11Q265), Unidad 1 |
| Semestre | 2026-II |
| Docente | Valencia Castillo, Edwin Alberto |
| Versión / fecha | v0.2 – 10/12/2026 |

### ¿Por qué se llama JASS-Cloro-CPS?
- **JASS:** Juntas Administradoras de Servicios de Saneamiento. Son las organizaciones comunales que administran el agua potable en los caseríos [2].
- **Cloro:** la función central del sistema, que es mantener el agua clorada en un nivel seguro [1], [3].
- **CPS:** *Cyber-Physical System* (sistema ciberfísico), porque integra el mundo físico (el agua del reservorio) con el procesamiento y la comunicación digital [4].

## 1. Problema y justificación

En los caseríos de Cajamarca el agua potable la administran las JASS. La cloración de los reservorios se hace de forma manual e irregular, sin medición continua. Como la dosis no sigue al caudal que ingresa, el cloro residual libre queda a menudo por debajo de 0.5 mg/L, el mínimo sanitario [1], y expone a la población a enfermedades diarreicas. Otras veces queda demasiado alto y la gente rechaza el agua por su olor y sabor [3]. Además, el operador no sabe a tiempo cuándo el reservorio está por vaciarse o cuándo ingresa agua turbia en temporada de lluvias, que supera los 5 UNT permitidos [1] y reduce la eficacia del cloro [3].

## 2. Ficha del Sistema de Interés

| Campo | Contenido |
|---|---|
| Nombre del SoI | JASS-Cloro-CPS |
| Propósito | Mantener el agua del reservorio de la JASS clorada en el rango sanitario y avisar a tiempo a los responsables cuando la calidad o la cantidad de agua están en riesgo. |
| Beneficiarios principales | Usuarios del caserío; operador y consejo directivo de la JASS; Centro de Salud / autoridad sanitaria; Área Técnica Municipal (ATM); personal de soporte y mantenimiento. |
| Incluye en primera fase | Supervisión continua de seis variables del agua (nivel, cloro residual libre, turbidez, caudal de ingreso, temperatura y pH); ajuste automático de la cloración según el caudal; protección del reservorio ante agua turbia; alertas locales y remotas; registro histórico trazable y reportes de cumplimiento; reporte de consumo de agua y de insumo de cloro; funcionamiento sin conexión y sin pérdida de datos recientes. |
| Se reserva para fase futura | Analítica predictiva: pronóstico de la demanda y detección de fugas o anomalías. Es solo consultiva y no forma parte de lo comprometido en la primera fase. |
| Exclusiones | Diseño interno del sistema (sensores, microcontrolador, red de comunicación, servidor, base de datos y código); otros tratamientos distintos de la cloración; obras de captación y de la red de distribución; gestión administrativa de la JASS (cuotas, padrón). |
| Supuestos y asuntos por validar | Ver la sección 6. |

## 3. Objetivos del sistema

**General:** asegurar que el agua que distribuye la JASS mantenga de forma continua un cloro residual seguro y que los responsables conozcan a tiempo las situaciones de riesgo.

**Específicos:**
- Mantener el cloro residual libre entre 0.5 y 1.0 mg/L aunque varíe el caudal de ingreso.
- Avisar oportunamente al operador de la JASS y al Centro de Salud ante cloro fuera de rango, agua turbia o reservorio bajo.
- Conservar un registro trazable de mediciones, dosis y eventos para la vigilancia sanitaria y para los indicadores de la ATM.
- Informar al consejo directivo el consumo de agua y el gasto de cloro para planificar compras y mantenimiento.

## 4. Límites de la Caja Negra

| Dentro del SoI | Fuera (entorno y externos) | Lo que cruza la frontera |
|---|---|---|
| JASS-Cloro-CPS como una sola unidad, sin descomponer | Captación y agua cruda; reservorio y red de distribución existentes; insumo de cloro; sol como fuente de energía; servicio de comunicación; operador y consejo directivo de la JASS; usuarios del caserío; Centro de Salud / autoridad sanitaria; ATM; personal de soporte y mantenimiento | **Entra:** agua cruda (materia), solución de cloro (materia), energía solar, acciones del operador (recarga, verificación, mantenimiento). **Sale:** agua clorada (materia), alertas locales y remotas, estado del reservorio, reportes de cumplimiento, consumo e insumo, e históricos (información). |

## 5. Preguntas clave de la Caja Negra

- **¿Qué problema resuelve?** La cloración irregular que deja el agua insegura o rechazada, y la falta de aviso oportuno sobre el reservorio.
- **¿Quiénes interactúan con él?** El operador y el consejo directivo de la JASS, los usuarios del caserío, el Centro de Salud, la ATM y el personal de soporte y mantenimiento.
- **¿Qué necesidades satisface?** Agua segura para consumir, alertas oportunas, información para planificar la operación y evidencia trazable de cumplimiento sanitario.
- **¿Qué funciones proporciona?** Supervisar el agua, ajustar la cloración, proteger el reservorio del agua turbia, alertar y reportar.
- **¿Qué recibe y qué entrega?** Recibe agua cruda, cloro, energía y acciones del operador. Entrega agua clorada, alertas, estado y reportes.
- **¿Cómo se sabe si cumple su propósito?** Con medidas de efectividad como el porcentaje de tiempo con cloro en rango o el tiempo de aviso ante un evento (se definen en C4).

## 6. Supuestos y asuntos por validar

- **SUP-01:** la JASS cuenta con un reservorio y con una práctica de cloración en funcionamiento.
- **SUP-02:** el reservorio no cuenta con suministro eléctrico confiable; se dispone de energía solar.
- **SUP-03:** la comunicación en el caserío es intermitente.
- **SUP-04:** el operador está capacitado para recargar la solución de cloro y verificar las mediciones.
- **SUP-05:** la ATM y el Centro de Salud aceptan recibir alertas y reportes.
- **Por validar:** volumen típico del reservorio; rango objetivo de cloro en el punto más alejado de la red; umbral de turbidez para proteger el reservorio; quién atiende las alertas fuera del horario del operador.

## 7. Equipo y responsabilidades

| Integrante | Rol en el equipo | Responsabilidad principal | Revisión asignada | Rama |
|---|---|---|---|---|
| E1: Evelin Vásquez | Visualización, Verificación e IA | C1 Stakeholders y necesidades | Casos de uso | `feature/stakeholders` |
| E2: Jackeline Huamán | Hardware y Borde (Edge) | C2 Casos de uso | Contexto | `feature/use-cases` |
| E3: Alexander Infante | Redes, IoT y Persistencia | C3 Contexto del sistema | MoE | `feature/system-context` |
| E4: Brayam Alfaro | Líder de Sistemas y Requisitos | C4 Medidas de efectividad (MoE) | Trazabilidad | `feature/moe`, `review/traceability` |
| Todos | — | Integración y control de calidad | Stakeholders | — |

Equipo: Alfaro Urtecho, Brayam Esmith (Líder de Sistemas y Requisitos); Huamán Espinoza, Jackeline Lisset (Hardware y Borde); Infante Chacon, Alexander (Redes, IoT y Persistencia); Vásquez Acosta, Evelin Yudith (Visualización, Verificación e IA).

## 8. Plan por hitos

| Hito | Qué se entrega | Evidencia en GitHub |
|---|---|---|
| 1 – Definición del sistema | Ficha de definición, README inicial, estructura de carpetas | Issues #1 y #2, primeros commits |
| 2 – Modelado conceptual | C1, C2, C3 y primeros modelos `.sysml` | Commits y PR por rama |
| 3 – Integración y validación | C4, trazabilidad, expediente final | PR revisados, modelo fuente, exportaciones |

## Referencias

[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.

[4] E. A. Lee y S. A. Seshia, *Introduction to Embedded Systems: A Cyber-Physical Systems Approach*, 2.ª ed. Cambridge, MA, EE. UU.: MIT Press, 2017.
