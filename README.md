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

## 6. Stakeholders y necesidades
Pendiente (Hito 2) – [`02_stakeholders_needs/`](02_stakeholders_needs/)

## 7. Casos de uso
Pendiente (Hito 2) – [`03_use_cases/`](03_use_cases/)

## 8. Contexto del sistema
Pendiente (Hito 2) – [`04_system_context/`](04_system_context/)

## 9. Measures of Effectiveness (MoE)
Pendiente (Hito 3) – [`05_moe/`](05_moe/)

## 10. Trazabilidad
Pendiente (Hito 3) – [`06_trazabilidad/`](06_trazabilidad/)

## 11. Modelos SysML
- Archivos fuente: [`07_sysml/`](07_sysml/)
- Herramienta utilizada: VS Code + Syside
- Versión de SysML: SysML v2
- Instrucciones para abrir el proyecto: clonar el repositorio, abrir la carpeta en VS Code con la extensión Syside y abrir los archivos `.sysml` de `07_sysml/`.

## 12. Integrantes y responsabilidades

| Integrante | Nombre | Rol en el equipo | Responsabilidad | Revisión asignada |
|---|---|---|---|---|
| E1 | Vásquez Acosta, Evelin Yudith | Visualización, Verificación e IA | C1 Stakeholders y necesidades | Casos de uso |
| E2 | Huamán Espinoza, Jackeline Lisset | Hardware y Borde (Edge) | C2 Casos de uso | Contexto |
| E3 | Infante Chacon, Alexander | Redes, IoT y Persistencia | C3 Contexto del sistema | MoE |
| E4 | Alfaro Urtecho, Brayam Esmith | Líder de Sistemas y Requisitos | C4 MoE | Trazabilidad |
| Todos | | | Integración y control de calidad | Stakeholders |

Flujo de trabajo: Issue asignado → rama (`feature/...` o `review/...`) → commits descriptivos → Pull Request → revisión de otro integrante → merge a `main`.

## 13. Historial de versiones

| Versión | Fecha | Cambio | Autor |
|---|---|---|---|
| 0.1 | 10/12/2026 | Estructura inicial del repositorio y README | E4 |

## 14. Referencias
[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.

[4] E. A. Lee y S. A. Seshia, *Introduction to Embedded Systems: A Cyber-Physical Systems Approach*, 2.ª ed. Cambridge, MA, EE. UU.: MIT Press, 2017.
