# Revisión de Calidad de Redacción — Requisitos W1 (`JASS-Cloro-CPS`)

- **Issue:** #30 — `[W1] Revisar la calidad de redacción de los requisitos`
- **Responsable:** Evelin Vásquez (`evelin-vasquez-a`)
- **Rol:** Calidad y verificación
- **Fuente revisada:** `02_caja_blanca/data/01_catalogo_requisitos_W1.csv` (`JC-REQ-001` a `JC-REQ-025`)
- **Rama:** `feature/w1-calidad`
- **Referencia metodológica:** ISO/IEC/IEEE 29148:2018 (necesario, claro, completo, atómico, verificable, factible, consistente y trazable)

## 1. Resumen ejecutivo

Se revisaron los **25 requisitos candidatos** resultantes de la consolidación de los issues #28 y #29. Los enunciados respetan el enfoque de **Caja Negra** (no introducen sensores, microcontroladores, redes, servidores, bases de datos ni código), no incluyen analítica predictiva (reservada para fase futura) y no inventan valores fuera de la ficha y C1–C4.

Durante la revisión cruzada del PR #29 se corrigieron **3 hallazgos de atomicidad y solapamiento**:
- `JC-REQ-009` se dividió en `JC-REQ-009` (conservación local) y `JC-REQ-023` (sincronización sin duplicados).
- `JC-REQ-012` se dividió en `JC-REQ-012` (interfaz de descarga clorada) y `JC-REQ-024` (interfaz de desvío hidráulico), eliminando la duplicidad con `JC-REQ-001` y `JC-REQ-004`.
- `JC-REQ-019` se dividió en `JC-REQ-019` (alerta crítica en ≤ 1 min) y `JC-REQ-025` (entrega regular del estado operativo).

Quedan como **hallazgos abiertos** para resolver en los siguientes issues:
- **Completitud de `open_issue_id`:** las filas con `TBD` tienen la referencia textual `AJ-##` en `acceptance_criterion`, pero la columna `open_issue_id` debe completarse al cerrar el issue **#33** (`AJ-01` a `AJ-10`).
- **Solapamiento menor:** `JC-REQ-022` se solapa parcialmente con `JC-REQ-001` en el rango de cloro; se recomienda mantener ambos diferenciando su propósito (`001` funcional de dosificación; `022` rendimiento/cumplimiento continuo de `MOE-01` y `MOE-02`).

## 2. Evaluación por requisito (8 criterios de calidad)

**Leyenda:** `✔` Cumple · `△` Cumple con observación / `TBD` pendiente · `✘` No cumple

| ID | Nombre | Necesario | Claro | Completo | Atómico | Verificable | Factible | Consistente | Trazable | Hallazgo y corrección propuesta |
|---|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| `JC-REQ-001` | Cloro residual por caudal | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta tolerancia de control y regla ante lecturas inválidas (`UC-01 E2`). **Corrección:** mantener `TBD` y vincular `AJ-##` en #33. |
| `JC-REQ-002` | Pausa por caudal nulo | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | Sin observaciones. Condición clara, atómica y verificable (`0 L/s`). |
| `JC-REQ-003` | Aviso preventivo por pH | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | Sin observaciones. Rango `6.5–8.5` explícito y sin interrumpir dosificación. |
| `JC-REQ-004` | Desvío por agua turbia | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta ventana de estabilización y criterio de fallo de actuador. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-005` | Alertas críticas locales y remotas | ✔ | △ | △ | ✔ | △ | ✔ | △ | ✔ | Discrepancia en el umbral de «nivel bajo» (`< 15 %` vs. MOE/flujos) y atención fuera de horario. **Corrección:** confirmar umbral único en #33. |
| `JC-REQ-006` | Resguardo de alertas sin enlace | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | Sin observaciones. Comportamiento observable y claro ante pérdida de enlace. |
| `JC-REQ-007` | Consulta local sin internet | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta tiempo de reposo y frescura máxima de lectura. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-008` | Reporte de consumo y gasto | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta fórmula/formato oficial de estimación de cloro. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-009` | Conservación local de registros | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | **Corregido en #29** (separado de `JC-REQ-023`). Falta política de retención y duración de respaldo (`SUP-03`). **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-010` | Recepción de agua cruda y variables | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Faltan rangos físicos válidos, unidades y tolerancias por variable. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-011` | Recepción de solución de cloro | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta concentración estándar y capacidad típica del insumo (`SUP-01`). **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-012` | Interfaz de descarga de agua clorada | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | **Corregido en #29** (separado de `JC-REQ-024`, referencia a `JC-REQ-001`). Faltan condiciones físicas de acoplamiento y volumen del reservorio. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-013` | Operación con energía solar autónoma | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta perfil numérico de demanda y autonomía mínima sin radiación solar (`SUP-02`). **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-014` | Registro de acciones del operador | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Faltan formato y campos mínimos del registro. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-015` | Interfaz de consultas y reportes de gestión | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Exactitud `±10 %` clara (`MOE-05`), falta fórmula oficial y contrastación. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-016` | Interfaz de vigilancia sanitaria | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Meta `≥ 95 %` clara (`MOE-06`), falta definir «día completo» y retención mínima. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-017` | Interfaz de monitoreo distrital ATM | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Antigüedad `≤ 24 h` clara (`MOE-07`), falta aclarar «plataforma central» y permisos. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-018` | Interfaz de diagnóstico y soporte técnico | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Falta catálogo de códigos de incidencia y parámetros de calibración (`UC-07 E1`). **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-019` | Oportunidad de alerta crítica al operador | ✔ | ✔ | △ | ✔ | △ | ✔ | △ | ✔ | **Corregido en #29** (separado de `JC-REQ-025`). Falta distinguir aviso local vs. remoto sin enlace y umbral de «nivel bajo». **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-020` | Detección completa de eventos críticos | ✔ | ✔ | △ | ✔ | △ | ✔ | △ | ✔ | Meta `100 %` sin falsos negativos clara (`MOE-09`), falta confirmar umbral numérico de «nivel bajo». **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-021` | Transmisión externa y confirmación de enlace | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | Meta `≥ 99 %` clara (`MOE-08`), falta política de retención, ventana de espera y reintentos. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-022` | Cumplimiento continuo de cloro residual | ✔ | ✔ | △ | ✔ | △ | △ | △ | ✔ | Solapamiento menor con `JC-REQ-001` (aportar meta del `100 %` de `MOE-01`/`02`). Falta validar factibilidad en campo y techo `≤ 1.0 mg/L`. **Corrección:** mantener diferenciado y registrar factibilidad en #33. |
| `JC-REQ-023` | Sincronización sin duplicados | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | **Nuevo por separación de `009`.** Falta criterio de recuperación de enlace y manejo de conflictos. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-024` | Interfaz de desvío hidráulico | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | **Nuevo por separación de `012`.** Falta validar umbral de turbidez (Ficha Sec. 6) y criterio de retorno/purga. **Corrección:** vincular `AJ-##` en #33. |
| `JC-REQ-025` | Entrega de estado operativo al operador | ✔ | ✔ | △ | ✔ | △ | ✔ | ✔ | ✔ | **Nuevo por separación de `019`.** Falta frecuencia de actualización y frescura máxima. **Corrección:** vincular `AJ-##` en #33. |

## 3. Verificación de reglas de alcance

- [x] Sin descomposición de Caja Negra (sin hardware, sensores, protocolos ni código).
- [x] Sin valores inventados; las brechas se mantienen como `TBD`.
- [x] Analítica predictiva excluida del compromiso de primera fase.
- [x] Todos los requisitos permanecen en estado `candidato`.
- [x] Modelos `C1–C4` no modificados.
- [ ] Completar la columna `open_issue_id` con los códigos `AJ-01` a `AJ-10` (depende del cierre de **#33**).

## 4. Acciones siguientes

1. Pasar al issue **#31** (*Elaborar la matriz de verificación*) usando estos 25 requisitos validados en redacción.
2. Cuando se cierre el issue **#33**, reemplazar `AJ-##` por los códigos reales en `01_catalogo_requisitos_W1.csv`.
3. Verificar la coherencia de IDs y relaciones en **#34** y **#35** con Aliot SysML v2.