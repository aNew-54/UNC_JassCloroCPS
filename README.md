# JASS-Cloro-CPS: cloración automatizada de agua potable rural

## 1. Información del proyecto
- Curso: UNC 11Q265 – Sistemas Complejos
- Equipo: JASS-Cloro-CPS
- Semestre: 2026-II
- Docente: Valencia Castillo, Edwin Alberto

## 2. Descripción del sistema
JASS-Cloro-CPS mantiene el agua del reservorio de una JASS (Junta Administradora de Servicios de Saneamiento) clorada en el rango sanitario y avisa a tiempo a los responsables cuando la calidad o la cantidad de agua están en riesgo. El nombre une **JASS** (quien administra el agua en el caserío), **Cloro** (su función central) y **CPS** (*Cyber-Physical System*, sistema ciberfísico). Detalle en [`01_caja_negra/01_documentacion/Ficha_Definicion_Sistema.md`](01_caja_negra/01_documentacion/Ficha_Definicion_Sistema.md).

## 3. Problema que aborda
En los caseríos de Cajamarca la cloración de los reservorios es manual e irregular. El cloro residual queda a menudo por debajo de 0.5 mg/L, el mínimo sanitario del D.S. N.° 031-2010-SA, o demasiado alto, y el operador no se entera a tiempo cuando el reservorio se vacía o ingresa agua turbia.

## 4. Objetivo del sistema
Asegurar que el agua que distribuye la JASS mantenga de forma continua un cloro residual seguro (0.5–1.0 mg/L) y que los responsables conozcan a tiempo las situaciones de riesgo.

## 5. Fases del proyecto

| Carpeta | Fase | Estado |
|---|---|---|
| [`01_caja_negra/`](01_caja_negra/) | Caja Negra: stakeholders, necesidades, casos de uso, contexto y medidas de efectividad | Entregado (Unidad 1) |
| [`02_caja_blanca/`](02_caja_blanca/) | Caja Blanca: W1, requisitos del sistema | En curso |
| `03_solucion/` | Solución | Pendiente; la carpeta se creará al llegar a esta fase |

La versión entregada de la Unidad 1, con la estructura de carpetas original, está en la etiqueta [`caja-negra-unidad-1`](https://github.com/aNew-54/UNC_JassCloroCPS/tree/caja-negra-unidad-1).

## 6. Equipo

| Integrante | GitHub | Rol en el equipo | Rol en W1 |
|---|---|---|---|
| Vásquez Acosta, Evelin Yudith | `evelin-vasquez-a` | Visualización, Verificación e IA | Calidad y verificación |
| Huamán Espinoza, Jackeline Lisset | `CatLiss1120` | Hardware y Borde (Edge) | Derivación de requisitos |
| Infante Chacon, Alexander | `AlexanderInfante99` | Redes, IoT y Persistencia | Contexto |
| Alfaro Urtecho, Brayam Esmith | `aNew-54` | Líder de Sistemas y Requisitos | Modelo e integración |

## 7. Flujo de trabajo

1. Tomar el issue asignado y actualizar `main` (`git checkout main && git pull`).
2. Crear una rama por issue, con el nombre que sugiere el issue.
3. Hacer commits descriptivos y subir la rama.
4. Abrir un Pull Request que enlace el issue y asignar como revisor a otro integrante.
5. Fusionar a `main` después de la revisión cruzada.
