# Auditoría de fuentes W1 — JASS-Cloro-CPS

- **Issue:** #27 (`feature/w1-auditoria`)
- **Responsable principal (revisión cruzada):** Alexander (`AlexanderInfante99`)
- **Redacción / apoyo:** Jackeline (`CatLiss1120`)
- **Salida:** `02_caja_blanca/docs/01_auditoria_fuentes_W1.md`
- **Reglas de alcance:** Caja Negra sin descomponer (sin sensores, microcontrolador, red, servidor, BD ni código); no modificar `01_caja_negra/` ni C1–C4; requisitos candidatos; analítica predictiva en fase futura; no inventar valores ni rellenar celdas vacías por inferencia; W1 en Aliot SysML v2 (C1–C4 originados con Syside).

## 1. Disponibilidad real de fuentes
Todas las fuentes de la línea base de Caja Negra (C1–C4) fueron verificadas en el paquete de documentación del proyecto:

- **Definición del sistema:** `Ficha_Definicion_Sistema.md` (v0.2, 10/12/2026).
- **C1 (Stakeholders y necesidades):** `02_stakeholders_needs/01_stakeholders_necesidades.csv`, `Matriz_Stakeholders_Necesidades.md` (`ST-01`–`ST-06`, `NE-01`–`NE-07`) y `07_sysml/C1_necesidades.sysml`.
- **C2 (Casos de uso):** `03_use_cases/02_casos_uso.csv`, `Catalogo_Casos_Uso.md`, `Especificaciones_UC.md` (`UC-01`–`UC-07`) y `07_sysml/C2_casos_uso.sysml`.
- **C3 (Contexto del sistema):** `04_system_context/01_flujos_contexto.csv`, `Contexto_Sistema.md` (`ENT-01`–`ENT-05`, `FL-01`–`FL-16B`) y `07_sysml/C3_contexto.sysml`.
- **C4 (Medidas de efectividad y trazabilidad):** `05_moe/04_medidas_efectividad.csv`, `Matriz_MoE.md` (`MOE-01`–`MOE-09`), `06_trazabilidad/05_trazabilidad.csv`, `Matriz_Trazabilidad.md` y `07_sysml/C4_moe_trazabilidad.sysml` (`CA-01`–`CA-09`).

## 2. Tabla de auditoría de fuentes

| Fuente | ID de origen | Hallazgo que puede derivar en requisito | Brecha |
| :--- | :--- | :--- | :--- |
| Ficha / Alcance | Ficha v0.2 (Sec. 2–3 y 6) | 6 variables supervisadas, cloro 0.5–1.0 mg/L, turbidez máx. 5 UNT, alertas, registro trazable y analítica predictiva en fase futura | Por validar en Sec. 6: volumen típico del reservorio, rango objetivo en punto más alejado, **umbral de turbidez para proteger el reservorio** (aunque C2/C3/C4 usan `> 5 UNT`) y atención fuera de horario |
| Ficha / Supuestos | `SUP-01`–`SUP-05` | Operación con infraestructura existente, energía solar, comunicación intermitente, operador capacitado y recepción por ATM/Centro de Salud | Sin perfil numérico de autonomía energética/respaldo ni política de retención en la ficha |
| Stakeholders / NE | `ST-01` / `NE-01` | Dosificación automática según caudal para mantener 0.5–1.0 mg/L | Sin tolerancia de control ni regla explícita ante lecturas inválidas |
| Stakeholders / NE | `ST-01` / `NE-02` | Avisos locales y remotos ante nivel bajo, cloro fuera de rango o agua turbia | Destinatario fuera del horario del operador por validar |
| Stakeholders / NE | `ST-02` / `NE-03` | Agua segura sin turbidez excesiva ni rechazo por olor/sabor | Confirmar criterio formal de cierre de desvío |
| Stakeholders / NE | `ST-03` / `NE-04` | Consolidado de consumo hídrico y gasto estimado de cloro | Sin fórmula ni formato oficial de estimación |
| Stakeholders / NE | `ST-04` / `NE-05` | Historial trazable y avisos de incumplimiento para vigilancia sanitaria | Falta ventana mínima de retención y canal formal |
| Stakeholders / NE | `ST-05` / `NE-06` | Indicadores consolidados distritales para asistencia técnica de la ATM | Condicionado a sincronización efectiva por estación |
| Stakeholders / NE | `ST-06` / `NE-07` | Continuidad operativa, conservación de datos recientes y diagnóstico ante cortes | `NE-07` incluye energía y comunicación; contrastar con disparador de `UC-07` |
| Casos de uso | `UC-01` | Ajuste por caudal; aviso con pH fuera de 6.5–8.5; pausa en 0 L/s | `E2` conserva dato inválido sin política de retención ni criterio formal de fallo |
| Casos de uso | `UC-02` | Desvío `> 5 UNT`, retorno `<= 5 UNT` y validación temporal ante turbulencia | Falta ventana de estabilización y criterio de fallo de actuador |
| Casos de uso | `UC-03` | Alertas visuales/sonoras locales y remotas contextualizadas; respaldo en `UC-07` | Fija nivel bajo en `< 15 %`, discrepante con `FL-11` y `MOE-04`/`MOE-09` |
| Casos de uso | `UC-04` | Consulta local in situ sin internet; mostrar dato no disponible sin valores ficticios | Falta tiempo de reposo y frescura máxima |
| Casos de uso | `UC-05` | Consolidación de consumo hídrico y gasto estimado con marca de desfase | Marcado como `Inferido del caso`; requiere validación |
| Casos de uso | `UC-06` | Reportes distritales y exportación para ATM y Centro de Salud | Precondición menciona "plataforma central" ausente en demás fuentes; marcado como `Inferido del caso` |
| Casos de uso | `UC-07` | Resguardo cronológico y sincronización sin duplicados tras corte de red | `A1` remite a política de retención en ficha que no existe |
| Contexto (C3) | `ENT-01`–`ENT-05` | Entidades externas: captación, reservorio/red, insumo de cloro, entorno solar y servicio de comunicación | Condiciones externas sin cuantificación (capacidad solar, perfil de intermitencia de red, volumen de reservorio) |
| Flujos (C3) | `FL-01`–`FL-04` (Materia) | Ingreso de agua cruda y cloro; entrega de agua clorada (0.5–1.0 mg/L) o desvío (`> 5 UNT`); distribución a usuarios | `FL-03` no detalla criterio de retorno ni volumen/tiempo de purga |
| Flujos (C3) | `FL-05` (Energía) | Radiación solar para alimentación eléctrica autónoma continua (`SUP-02`) | Sin perfil numérico de demanda ni días de autonomía |
| Flujos (C3) | `FL-06`–`FL-10` (Info entrada) | Registro de recarga/mantenimiento (`ST-01`), solicitudes de consulta (`ST-03`, `ST-04`, `ST-05`) y diagnóstico/calibración (`ST-06`) | Sin especificación de permisos, frecuencia ni formato de entrada |
| Flujos (C3) | `FL-11`–`FL-15` (Info salida) | Alertas/estado (`ST-01`), reportes de consumo (`ST-03`), avisos/históricos (`ST-04`), indicadores (`ST-05`) y diagnóstico (`ST-06`) | `FL-11` solo menciona "nivel bajo" sin el umbral `< 15 %` de `UC-03` |
| Flujos (C3) | `FL-16A` / `FL-16B` (Enlace) | Transmisión de telemetría, alertas e históricos sincronizados y recepción de disponibilidad/ACK | No define mecanismo de reintento, orden de prioridad ni ventana de espera (timeouts) |
| MOE (C4) | `MOE-01` / `CA-01` | 100 % de muestras del mes con cloro residual libre `>= 0.5 mg/L` (`NE-01`) | Más estricto que el reglamento (90 %); requiere validación de factibilidad en campo |
| MOE (C4) | `MOE-02` / `CA-02` | 100 % del tiempo en banda 0.5–1.0 mg/L evaluado en el piso sanitario `>= 0.5 mg/L`; techo `<= 1.0 mg/L` por aceptabilidad (`NE-03`) | `CA-02` (`pctTiempoCloroEnBanda >= 100.0`) mezcla piso sanitario obligatorio con techo de aceptabilidad; precisar en `#28` |
| MOE (C4) | `MOE-03` / `CA-03` | 100 % de ingresos con turbidez `> 5 UNT` desviados dentro de la autonomía (`SUP-02`) | Depende de validar umbral de turbidez y autonomía energética en la ficha |
| MOE (C4) | `MOE-04` / `CA-04` | Tiempo de aviso al operador `<= 1 min` en el 100 % de eventos críticos (`NE-02`) | Define evento crítico como "nivel bajo" sin el `< 15 %` de `UC-03`; no distingue aviso local vs. remoto sin red |
| MOE (C4) | `MOE-05` / `CA-05` | Diferencia entre gasto de cloro reportado y real `<= ±10 %` (`NE-04`) | Falta método de contrastación con el consumo real |
| MOE (C4) | `MOE-06` / `CA-06` | Días con registro histórico completo y consultable `>= 95 %` (`NE-05`) | Falta definir qué constituye un "día completo" (frecuencia mínima de registro) |
| MOE (C4) | `MOE-07` / `CA-07` | Antigüedad máxima de indicadores consultados por la ATM `<= 24 h` (`NE-06`) | Condicionado a la disponibilidad del enlace externo (`SUP-03`) |
| MOE (C4) | `MOE-08` / `CA-08` | Registros conservados y sincronizados `>= 99 %` tras interrupción dentro de autonomía (`SUP-02`, `SUP-03`) | Falta cuantificar la duración máxima de la autonomía y la política de retención |
| MOE (C4) | `MOE-09` / `CA-09` | 100 % de eventos críticos detectados y avisados — cero falsos negativos (`NE-02`) | También usa "nivel bajo" sin `< 15 %`; tasa de falsos positivos y precisión quedan como MoP en Caja Blanca |
| SysML v2 (C1) | `JASS_C1_Necesidades` | `JASSCloroCPS` como unidad única, `ST-01`–`ST-06` y `NE-01`–`NE-07` alineados | Comentario de `VistaNecesidades` dice que la relación con stakeholders está en la matriz, pero el modelo ya incluye `stakeholder` en cada `requirement` |
| SysML v2 (C2) | `JASS_C2_CasosUso` | `UC-01`–`UC-07` con actores y objetivos; menciones textuales a `UC-01`, `UC-03` y `UC-07` | Faltan relaciones formales (`UC-01 -> UC-03`, `UC-03 -> UC-07`, `UC-02 -> UC-03` y `UC-02 (A1) -> UC-01`); solo figuran en `doc` / `Especificaciones_UC.md` |
| SysML v2 (C3) | `JASS_C3_Contexto` | `ENT-01`–`ENT-05` y 17 flujos (`FL-01`–`FL-16B`) tipificados en materia, energía e información | Comentario de cabecera referencia `Ficha_Definición_Sistema.md` (con tilde) en vez de `Ficha_Definicion_Sistema.md` |
| SysML v2 (C4) | `JASS_C4_MoE` | `MOE-01`–`MOE-09`, `CA-01`–`CA-09` y dependencias de trazabilidad desde C2, C3 y CA hacia C1 | `CA-02` agrupa piso sanitario y techo de aceptabilidad en una sola restricción (`>= 100.0`) |
| Trazabilidad | `05_trazabilidad.csv` / `Matriz_Trazabilidad.md` | Cobertura completa: 7 NE, 7 UC, 17 flujos y 9 MOE trazados entre sí | Nota desactualizada en `Matriz_Trazabilidad.md` dice que `UC-06` sigue unido a `UC-05` en `02_casos_uso.csv` (issue #16), pero en el CSV actual ya está separado |

## 3. Análisis de celdas vacías y elementos sin correspondencia directa
*(No se rellenan celdas por inferencia; se documenta la razón estructural de cada ausencia).*

| Elemento / Campo | Matriz afectada | Situación registrada | Explicación / criterio |
| :--- | :--- | :--- | :--- |
| `ST-02` (Usuarios del caserío) | C2 (`02_casos_uso.csv`) | No figura como actor | Reciben el agua tratada por la red (`FL-04`), sin interactuar directamente con el sistema; `NE-03` se satisface mediante `UC-01` y `UC-02`. |
| `ENT-01`–`ENT-05` | C1 (`01_stakeholders_necesidades.csv`) | No figuran en C1 | Son entorno físico, insumos e infraestructura externa, no stakeholders humanos/institucionales; solo se modelan en C3 y se trazan mediante sus flujos. |
| `FL-16B` (Disponibilidad y ACK de enlace) | Trazabilidad (`05_trazabilidad.csv`) | Sin stakeholder originador directo | Interacción técnica de retorno desde `ENT-05`; sostiene `NE-07` junto con `FL-16A`. |
| `Actores_Secundarios = Ninguno` | C2 (`02_casos_uso.csv`) | Sin actor secundario en `UC-01`, `UC-02`, `UC-04` y `UC-07` | Es válido en el diseño actual; solo `UC-03`, `UC-05` y `UC-06` requieren actor secundario (`ST-04` o `ST-01`). |

## 4. Inconsistencias obligatorias registradas
1. **UC-06 ("plataforma central"):** exige como precondición una "plataforma central" que no aparece en los demás artefactos.
2. **UC-07 vs. NE-07:** el disparador de `UC-07` es la interrupción de comunicación y la energía aparece solo en `E1`, mientras `NE-07` incluye ambas.
3. **UC-07 (A1) y política de retención:** remite a la ficha una política de retención por validar que no está listada en ella.
4. **UC-03 vs. MOE y flujos:** `UC-03` fija el nivel bajo en `< 15 %`; en cambio, `FL-11` (`01_flujos_contexto.csv`) y `MOE-04`/`MOE-09` (`04_medidas_efectividad.csv`) solo mencionan "nivel bajo".
5. **Relaciones en SysML v2 (`C2_casos_uso.sysml`):** **confirmado que faltan como relaciones formales** en `JASS_C2_CasosUso` tanto `UC-01 -> UC-03` y `UC-03 -> UC-07`, como también `UC-02 -> UC-03` y `UC-02 (A1) -> UC-01`; solo figuran como texto dentro de `doc` o en `Especificaciones_UC.md`/`Catalogo_Casos_Uso.md`, y `VistaCasosUso` no las expone.

## 5. Observaciones menores de consistencia cruzada
- **Ficha Sec. 6 (`Por validar`):** mantiene como pendiente el umbral de turbidez para proteger el reservorio, mientras C2 (`UC-02`), C3 (`FL-03`) y C4 (`MOE-03`) ya utilizan `> 5 UNT`.
- **`Matriz_Trazabilidad.md`:** conserva una nota pendiente del issue #16 indicando que `UC-06` quedó unido a `UC-05` en `02_casos_uso.csv`, aunque en la versión actual ambos registros ya están separados.
- **`C3_contexto.sysml`:** comentario de cabecera cita `Ficha_Definición_Sistema.md` con tilde en lugar de `Ficha_Definicion_Sistema.md`.
- **`MOE-02` / `CA-02`:** la restricción `pctTiempoCloroEnBanda >= 100.0` debe separarse o precisarse al redactar requisitos en `#28`, distinguiendo el piso sanitario obligatorio (`>= 0.5 mg/L`) del límite superior de aceptabilidad (`<= 1.0 mg/L`).

## 6. Cierre y pase a derivación (#28)
- Conservar `01_caja_negra/` sin modificaciones.
- Actualizar el PR #38 desde `feature/w1-auditoria` hacia `main` y solicitar revisión cruzada a Alexander (`AlexanderInfante99`); al fusionar, avanzar a `JC-REQ-001`–`JC-REQ-009` en `02_caja_blanca/data/01_catalogo_requisitos_W1.csv`.