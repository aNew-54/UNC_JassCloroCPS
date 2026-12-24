# Auditoría de fuentes W1 — JASS-Cloro-CPS

- **Issue:** #27 (`feature/w1-auditoria`)
- **Responsable principal (revisión cruzada):** Alexander (`AlexanderInfante99`)
- **Redacción / apoyo:** Jackeline (`CatLiss1120`)
- **Salida:** `02_caja_blanca/docs/01_auditoria_fuentes_W1.md`
- **Reglas de alcance:** Caja Negra sin descomponer (sin sensores, microcontrolador, red, servidor, BD ni código); no modificar `01_caja_negra/` ni C1–C4; requisitos candidatos; analítica predictiva en fase futura; no inventar valores ni rellenar celdas vacías por inferencia; W1 en Aliot SysML v2 (C1–C4 originados con Syside).

## 1. Disponibilidad real de fuentes
- **Verificadas en esta auditoría:** `Ficha_Definicion_Sistema.md` (v0.2, 10/12/2026), `02_stakeholders_needs/01_stakeholders_necesidades.csv` (`ST-01`–`ST-06`, `NE-01`–`NE-07`), `03_use_cases/02_casos_uso.csv` (`UC-01`–`UC-07`), `07_sysml/C1_necesidades.sysml` y `07_sysml/C2_casos_uso.sysml`.
- **Pendientes de confirmar en el repositorio:** eventuales archivos de flujos (`FL`) o medidas de efectividad (`MOE`) fuera de las fuentes revisadas; no se infieren IDs ni se completan celdas vacías.

## 2. Tabla de auditoría de fuentes
| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha |
| :--- | :--- | :--- | :--- |
| Ficha / Alcance | Ficha v0.2 (Sec. 2–3) | 6 variables supervisadas, cloro 0.5–1.0 mg/L, turbidez máx. 5 UNT, alertas y registro trazable | Por validar: volumen del reservorio, rango en punto más alejado y atención fuera de horario |
| Ficha / Supuestos | `SUP-01`–`SUP-05` | Operación con energía solar y comunicación intermitente | Sin perfil numérico ni política de retención en la ficha |
| Stakeholders / NE | `ST-01` / `NE-01` | Dosificación automática según caudal para mantener 0.5–1.0 mg/L | Sin tolerancia de control ni regla explícita ante lecturas inválidas |
| Stakeholders / NE | `ST-01` / `NE-02` | Avisos locales y remotos ante nivel bajo, cloro fuera de rango o agua turbia | Destinatario fuera del horario del operador por validar |
| Stakeholders / NE | `ST-02` / `NE-03` | Agua segura sin turbidez excesiva ni rechazo por olor/sabor | Confirmar criterio formal de cierre de desvío |
| Stakeholders / NE | `ST-03` / `NE-04` | Consolidado de consumo hídrico y gasto estimado de cloro | Sin fórmula ni formato oficial de estimación |
| Stakeholders / NE | `ST-04` / `NE-05` | Historial trazable y avisos de incumplimiento para vigilancia sanitaria | Falta ventana mínima de retención y canal formal |
| Stakeholders / NE | `ST-05` / `NE-06` | Indicadores consolidados distritales para asistencia técnica de la ATM | Condicionado a sincronización efectiva por estación |
| Stakeholders / NE | `ST-06` / `NE-07` | Continuidad operativa, conservación de datos recientes y diagnóstico ante cortes | `NE-07` incluye energía y comunicación; contrastar con disparador de `UC-07` |
| Casos de uso | `UC-01` | Ajuste por caudal; aviso con pH fuera de 6.5–8.5; pausa en 0 L/s | `E2` conserva dato inválido sin política de retención ni `AJ-##` |
| Casos de uso | `UC-02` | Desvío > 5 UNT, retorno <= 5 UNT y validación temporal | Falta ventana de estabilización y criterio de fallo de actuador |
| Casos de uso | `UC-03` | Alertas visuales/sonoras locales y remotas contextualizadas; respaldo en `UC-07` | Fija nivel bajo en `< 15 %`, discrepante con MOE/flujos |
| Casos de uso | `UC-04` | Consulta local in situ sin internet; mostrar no disponible sin valores ficticios | Falta tiempo de reposo y frescura máxima |
| Casos de uso | `UC-05` | Consolidación de consumo hídrico y gasto estimado con marca de desfase | Marcado como `Inferido del caso`; requiere validación |
| Casos de uso | `UC-06` | Reportes distritales y exportación para ATM y Centro de Salud | Precondición menciona "plataforma central" ausente en demás fuentes |
| Casos de uso | `UC-07` | Resguardo cronológico y sincronización sin duplicados tras corte de red | `A1` remite a política de retención en ficha que no existe |
| SysML v2 (C1) | `JASS_C1_Necesidades` | `JASSCloroCPS` como unidad única, `ST-01`–`ST-06` y `NE-01`–`NE-07` alineados | Comentario de `VistaNecesidades` dice que la relación con stakeholders está en la matriz, pero el modelo ya incluye `stakeholder` en cada `requirement` |
| SysML v2 (C2) | `JASS_C2_CasosUso` | `UC-01`–`UC-07` con actores y objetivos; menciones textuales a `UC-03` y `UC-07` | Las relaciones `UC-01 -> UC-03` y `UC-03 -> UC-07` no están modeladas formalmente (solo en `doc`) |
| Flujos / MOE | `FL` / `MOE` | Referencias en ficha (Sec. 4–5) a intercambios y métricas de efectividad | Sin IDs/CSV verificados en el alcance auditado; no inferir |

## 3. Inconsistencias obligatorias registradas
1. **UC-06 ("plataforma central"):** exige como precondición una "plataforma central" que no aparece en los demás artefactos.
2. **UC-07 vs. NE-07:** el disparador de `UC-07` es la interrupción de comunicación y la energía aparece solo en `E1`, mientras `NE-07` incluye ambas.
3. **UC-07 (A1) y política de retención:** remite a la ficha una política de retención por validar que no está listada en ella.
4. **UC-03 vs. MOE y flujos:** `UC-03` fija el nivel bajo en `< 15 %`; las MOE y los flujos solo mencionan "nivel bajo".
5. **Relaciones en SysML v2 (`UC-01 -> UC-03` y `UC-03 -> UC-07`):** **confirmado que faltan como relaciones formales** en `07_sysml/C2_casos_uso.sysml` (`JASS_C2_CasosUso`); solo figuran como texto dentro de `doc` en `DosificarCloroSegunCaudal` y `GestionarAlertasCriticas`, y `VistaCasosUso` no las expone.

## 4. Cierre y pase a derivación (#28)
- Conservar `01_caja_negra/` sin modificaciones.
- Abrir PR desde `feature/w1-auditoria` hacia `main` y pedir revisión cruzada a Alexander (`AlexanderInfante99`); al fusionar, avanzar a `JC-REQ-001`–`JC-REQ-009` en `02_caja_blanca/data/01_catalogo_requisitos_W1.csv`.