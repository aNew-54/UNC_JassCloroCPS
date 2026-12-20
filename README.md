# JASS-Cloro-CPS: cloración automatizada de agua potable rural

## 1. Información del proyecto
- Curso: UNC 11Q265 – Sistemas Complejos
- Unidad: 1
- Equipo: JASS-Cloro-CPS
- Semestre: 2026-II
- Docente: Valencia Castillo, Edwin Alberto

## 2. Descripción del sistema
JASS-Cloro-CPS mantiene el agua del reservorio de una JASS (Junta Administradora de Servicios de Saneamiento) clorada en el rango sanitario y avisa a tiempo a los responsables cuando la calidad o la cantidad de agua están en riesgo. El nombre une **JASS** (quien administra el agua en el caserío), **Cloro** (su función central) y **CPS** (*Cyber-Physical System*, sistema ciberfísico). Detalle en [`01_documentacion/Ficha_Definicion_Sistema.md`](01_documentacion/Ficha_Definicion_Sistema.md).

## 3. Problema que aborda
En los caseríos de Cajamarca la cloración de los reservorios es manual e irregular. El cloro residual queda a menudo por debajo de 0.5 mg/L, el mínimo sanitario del D.S. N.° 031-2010-SA, o demasiado alto, y el operador no se entera a tiempo cuando el reservorio se vacía o ingresa agua turbia.

## 4. Objetivo del sistema
Asegurar que el agua que distribuye la JASS mantenga de forma continua un cloro residual seguro (0.5–1.0 mg/L) y que los responsables conozcan a tiempo las situaciones de riesgo.

## 5. Alcance: Caja Negra
El sistema se trata como una sola unidad, vista desde fuera. Se modelan sus stakeholders, necesidades, casos de uso, contexto y medidas de efectividad. **No** se incluye su arquitectura interna: sensores, microcontrolador, red, servidor, base de datos ni código.

## 6. Stakeholders y necesidades (C1)
Seis stakeholders y siete necesidades, cada una con prioridad, justificación y fuente.

| Stakeholder | Tipo | Necesidad |
|---|---|---|
| ST-01 Operador de la JASS | Primario | NE-01 cloro en rango, NE-02 aviso oportuno |
| ST-02 Usuarios del caserío | Primario | NE-03 agua segura |
| ST-03 Consejo Directivo de la JASS | Primario | NE-04 consumo y gasto de cloro |
| ST-04 Centro de Salud / autoridad sanitaria | Secundario | NE-05 registros trazables |
| ST-05 Área Técnica Municipal (ATM) | Secundario | NE-06 indicadores consolidados |
| ST-06 Personal de soporte y mantenimiento | Secundario | NE-07 continuidad sin pérdida de datos |

Archivos: [`02_stakeholders_needs/`](02_stakeholders_needs/) · Modelo: [`07_sysml/C1_necesidades.sysml`](07_sysml/C1_necesidades.sysml) · Vista: [`08_exportaciones/C1_Vista_Necesidades.png`](08_exportaciones/C1_Vista_Necesidades.png)

## 7. Casos de uso (C2)
Siete casos de uso, cada uno con actor, escenario principal, alternos y resultado esperado.

| ID | Caso de uso | Necesidad |
|---|---|---|
| UC-01 | Dosificar cloro automáticamente según caudal | NE-01, NE-03 |
| UC-02 | Desviar agua turbia ante eventos de lluvia | NE-03 |
| UC-03 | Gestionar alertas críticas locales y remotas | NE-02, NE-05 |
| UC-04 | Consultar estado operativo en tiempo real en reservorio | NE-02 |
| UC-05 | Consultar consumo hídrico y gasto estimado de insumo clorador | NE-04 |
| UC-06 | Monitorear cumplimiento sanitario y generar reportes distritales | NE-05, NE-06 |
| UC-07 | Gestionar continuidad operativa y sincronización ante cortes de red | NE-07 |

Archivos: [`03_use_cases/`](03_use_cases/) · Modelo: [`07_sysml/C2_casos_uso.sysml`](07_sysml/C2_casos_uso.sysml) · Vista: [`08_exportaciones/C2_Vista_Casos_Uso.png`](08_exportaciones/C2_Vista_Casos_Uso.png)

## 8. Contexto del sistema (C3)
El sistema interactúa con los seis stakeholders y con cinco entidades externas: captación y agua cruda (ENT-01), reservorio y red de distribución (ENT-02), insumo de cloro (ENT-03), entorno solar (ENT-04) y servicio externo de comunicación (ENT-05). Se describen 16 flujos de materia, energía e información (FL-01 a FL-16B).

Archivos: [`04_system_context/`](04_system_context/) · Modelo: [`07_sysml/C3_contexto.sysml`](07_sysml/C3_contexto.sysml) · Vista: [`08_exportaciones/C3_Vista_Contexto.png`](08_exportaciones/C3_Vista_Contexto.png)

## 9. Measures of Effectiveness (C4)

| ID | Medida de efectividad | Criterio | Necesidad |
|---|---|---|---|
| MOE-01 | Muestras con cloro residual libre ≥ 0.5 mg/L | 100 % de las muestras del mes | NE-01 |
| MOE-02 | Tiempo con cloro residual libre en 0.5–1.0 mg/L | 100 % para el piso ≥ 0.5 mg/L (techo ≤ 1.0 mg/L: criterio por acordar en el issue) | NE-03 |
| MOE-03 | Ingresos con turbidez > 5 UNT desviados | 100 % de los eventos, dentro de la autonomía | NE-03 |
| MOE-04 | Tiempo entre un evento crítico y el aviso al operador | ≤ 1 min en el 100 % de los eventos críticos, sin excepciones | NE-02 |
| MOE-05 | Diferencia entre el gasto de cloro reportado y el real | ≤ ±10 % | NE-04 |
| MOE-06 | Días con registro histórico completo | ≥ 95 % | NE-05 |
| MOE-07 | Antigüedad de los indicadores que consulta la ATM | ≤ 24 h | NE-06 |
| MOE-08 | Registros conservados tras una interrupción | ≥ 99 %, dentro de la autonomía | NE-07 |
| MOE-09 | Eventos críticos detectados y avisados (cero falsos negativos) | 100 % de los eventos críticos | NE-02 |

Archivos: [`05_moe/`](05_moe/) · Modelo: [`07_sysml/C4_moe_trazabilidad.sysml`](07_sysml/C4_moe_trazabilidad.sysml) (atributos del sistema y un criterio de aceptación por MoE)

## 10. Trazabilidad
Cada necesidad se sigue desde su stakeholder hasta los casos de uso, las interacciones externas y las MoE que la verifican. Todas las necesidades tienen al menos un caso de uso, una interacción externa y una MoE.

Archivos: [`06_trazabilidad/`](06_trazabilidad/) · Relaciones en el modelo: `dependency` en [`07_sysml/C4_moe_trazabilidad.sysml`](07_sysml/C4_moe_trazabilidad.sysml)

Hallazgos de la revisión:
- **C3 redefinía el sistema y los stakeholders de C1** en lugar de reutilizarlos, lo que separaba el contexto del resto del modelo. Se corrigió importando `JASS_C1_Necesidades` (issue #15).
- **Falta la fila UC-06 en `03_use_cases/02_casos_uso.csv`:** quedó unida al final de UC-05. UC-06 sí está en el catálogo, las especificaciones y el modelo. Queda pendiente en el issue #16.

## 11. Modelos SysML
- Archivos fuente: [`07_sysml/`](07_sysml/): `C1_necesidades.sysml`, `C2_casos_uso.sysml`, `C3_contexto.sysml` y `C4_moe_trazabilidad.sysml`. Cada archivo importa los paquetes que necesita, así que todos comparten el mismo sistema y los mismos stakeholders.
- Herramienta utilizada: VS Code + Syside
- Versión de SysML: SysML v2
- Instrucciones para abrir el proyecto: clonar el repositorio, abrir la carpeta en VS Code con la extensión Syside y abrir los archivos `.sysml` de `07_sysml/`.
- Las vistas exportadas están en [`08_exportaciones/`](08_exportaciones/) y las capturas de cada integrante en [`09_evidencias/`](09_evidencias/).

## 12. Integrantes y responsabilidades

| Integrante | Nombre | Rol en el equipo | Responsabilidad | Revisión asignada |
|---|---|---|---|---|
| E1 | Vásquez Acosta, Evelin Yudith | Visualización, Verificación e IA | C1 Stakeholders y necesidades | Casos de uso |
| E2 | Huamán Espinoza, Jackeline Lisset | Hardware y Borde (Edge) | C2 Casos de uso | Contexto |
| E3 | Infante Chacon, Alexander | Redes, IoT y Persistencia | C3 Contexto del sistema | MoE |
| E4 | Alfaro Urtecho, Brayam Esmith | Líder de Sistemas y Requisitos | C4 MoE | Trazabilidad |
| Todos | | | Integración y control de calidad | Stakeholders |

Flujo de trabajo: Issue asignado → rama (`feature/...` o `review/...`) → commits descriptivos → Pull Request → revisión de otro integrante → merge a `main`. Las bitácoras individuales están en [`10_contribuciones_individuales/`](10_contribuciones_individuales/).

## 13. Historial de versiones

| Versión | Fecha | Cambio | Autor |
|---|---|---|---|
| 0.1 | 10/12/2026 | Estructura inicial del repositorio y README | E4 |
| 0.2 | 10/12/2026 | Ficha de definición del sistema (PR #11) | E1 |
| 0.3 | 12/12/2026 | C1 Stakeholders y necesidades (PR #12) | E1 |
| 0.4 | 13/12/2026 | C2 Casos de uso (PR #13) | E2 |
| 0.5 | 13/12/2026 | C3 Contexto del sistema (PR #14) | E3 |
| 0.6 | 14/12/2026 | C4 Medidas de efectividad | E4 |
| 0.7 | 14/12/2026 | Revisión de trazabilidad, corrección de C3 y README completo | E4 |

## 14. Referencias
[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.

[4] E. A. Lee y S. A. Seshia, *Introduction to Embedded Systems: A Cyber-Physical Systems Approach*, 2.ª ed. Cambridge, MA, EE. UU.: MIT Press, 2017.

[5] Ministerio de Vivienda, Construcción y Saneamiento, *Reglamento del Decreto Legislativo N.° 1280, D.S. N.° 019-2017-VIVIENDA*, art. 118. Diario Oficial El Peruano, Lima, Perú, 2017.

[6] Superintendencia Nacional de Servicios de Saneamiento (SUNASS), *Metodología para determinar el importe de la cuota familiar por la prestación de los servicios de saneamiento en el ámbito rural*, Res. N.° 028-2018-SUNASS-CD. Lima, Perú, 2018.

[7] Superintendencia Nacional de Servicios de Saneamiento (SUNASS), *Reglamento de Calidad de la Prestación de los Servicios de Saneamiento en el Ámbito Rural*, Res. N.° 015-2020-SUNASS-CD. Lima, Perú, 2020.

[8] World Health Organization, *Guidelines for Drinking-water Quality*, 4th ed. incorporating the 1st and 2nd addenda. Geneva, Switzerland: WHO, 2022.
