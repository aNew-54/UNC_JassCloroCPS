# C2 – Especificación de casos de uso

## UC-01 – Dosificar cloro automáticamente según caudal

- **Objetivo:** Mantener el cloro residual libre dentro del rango sanitario (0.5 - 1.0 mg/L) ajustando la dosis proporcionalmente al caudal de ingreso.
- **Actor principal:** Operador de la JASS (ST-01) · **Secundarios:** Ninguno
- **Necesidad que satisface:** NE-01, NE-03 (ST-01, ST-02)
- **Precondiciones:** El sistema se encuentra operativo, cuenta con suministro de solución clorada y el agua entrante presenta turbidez dentro del límite aceptable (<= 5 UNT).
- **Disparador:** Ingreso de agua al reservorio.
- **Flujo principal:**
  1. El sistema mide continuamente el caudal de entrada y las variables fisicoquímicas del agua.
  2. Determina la dosis necesaria para mantener el cloro residual entre 0.5 y 1.0 mg/L.
  3. Ajusta automáticamente la cloración de inmediato.
  4. Registra el evento operativo con marca temporal.
- **Flujos alternativos:**
  - A1. Si el pH se encuentra fuera del rango óptimo (6.5 - 8.5), el sistema mantiene la dosificación y emite un aviso preventivo al Operador de la JASS sobre posible baja eficacia desinfectante.
  - A2. Si el caudal de ingreso es nulo (0 L/s), suspende la dosificación para evitar sobrecloración.
- **Excepciones:**
  - E1. Si el cloro residual sale del margen sanitario (< 0.5 o > 1.0 mg/L) pese al ajuste, dispara inmediatamente UC-03 (Gestionar alertas críticas).
  - E2. Si la lectura de caudal o cloro no supera la validación de rango físico, conserva el dato como inválido y alerta al operador.
- **Postcondiciones:** Agua desinfectada dentro del estándar sanitario lista para consumo y registro histórico almacenado.

## UC-02 – Desviar agua turbia ante eventos de lluvia

- **Objetivo:** Proteger la calidad del agua almacenada evitando el ingreso de sedimentos al reservorio cuando la turbidez supera los 5 UNT.
- **Actor principal:** Operador de la JASS (ST-01) · **Secundarios:** Ninguno
- **Necesidad que satisface:** NE-03 (ST-01, ST-02)
- **Precondiciones:** El sistema se encuentra operativo supervisando el flujo proveniente de la fuente de captación.
- **Disparador:** Una medición válida de turbidez en la línea de ingreso supera el umbral de 5 UNT.
- **Flujo principal:**
  1. El sistema detecta que la turbidez del agua entrante supera los 5 UNT.
  2. De inmediato cierra el ingreso al reservorio y desvía el flujo hacia el canal de purga.
  3. Activa la alerta crítica local y remota (UC-03).
  4. Registra el inicio del evento de desvío.
- **Flujos alternativos:**
  - A1. Cuando la turbidez desciende de forma estable a <= 5 UNT, el sistema restablece el ingreso al reservorio y reanuda la dosificación normal (UC-01).
- **Excepciones:**
  - E1. Si la turbidez fluctúa rápidamente alrededor de 5 UNT por turbulencia, aplica validación temporal antes de alternar el desvío.
  - E2. Si no se confirma el cambio de estado tras la orden de desvío, emite alerta de falla operativa.
- **Postcondiciones:** El agua turbia queda desviada fuera del reservorio y la población queda protegida frente a sedimentos y patógenos asociados.

## UC-03 – Gestionar alertas críticas locales y remotas

- **Objetivo:** Advertir oportuna y contextualizadamente ante condiciones de riesgo sanitario o desabastecimiento (cloro fuera de rango, turbidez > 5 UNT o nivel < 15%).
- **Actor principal:** Operador de la JASS (ST-01) · **Secundarios:** Centro de Salud / Autoridad Sanitaria (ST-04)
- **Necesidad que satisface:** NE-02, NE-05 (ST-01, ST-04)
- **Precondiciones:** El sistema está activo y los umbrales operativos están configurados (cloro < 0.5 o > 1.0 mg/L; turbidez > 5 UNT; nivel < 15%).
- **Disparador:** Una variable medida supera o cae por debajo de los umbrales críticos definidos.
- **Flujo principal:**
  1. El sistema identifica la superación del umbral crítico y valida la lectura.
  2. Activa inmediatamente señales visuales y sonoras locales en el reservorio.
  3. Envía una notificación remota contextualizada (variable, valor, ubicación y hora) al Operador de la JASS y al Centro de Salud.
  4. El actor consulta el detalle de la alerta para intervenir.
- **Flujos alternativos:**
  - A1. Si no existe conectividad remota en el caserío, mantiene activas las señales locales in situ y resguarda la alerta para enviarla al restablecerse la conexión (UC-07).
- **Excepciones:**
  - E1. Si la lectura no supera las reglas de validación de calidad, no dispara falsa alarma sanitaria y registra incidencia técnica (UC-07).
  - E2. Si falla la entrega de la notificación remota, reintenta el envío hasta confirmar la entrega.
- **Postcondiciones:** Alerta emitida de inmediato en el reservorio, notificada remotamente (si hay enlace) y registrada en el historial.

## UC-04 – Consultar estado operativo en tiempo real en reservorio

- **Objetivo:** Permitir al operador verificar in situ las variables fisicoquímicas y el estado del servicio sin depender de conexión a internet.
- **Actor principal:** Operador de la JASS (ST-01) · **Secundarios:** Ninguno
- **Necesidad que satisface:** NE-02 (ST-01)
- **Precondiciones:** El operador se encuentra en el reservorio y el sistema cuenta con alimentación energética.
- **Disparador:** El operador requiere inspeccionar las condiciones actuales del agua o verificar el funcionamiento tras mantenimiento.
- **Flujo principal:**
  1. El operador consulta el estado en el reservorio.
  2. El sistema presenta los valores actualizados de nivel (%), cloro residual (mg/L), turbidez (UNT), caudal (L/s), temperatura (°C), pH y estado operativo.
  3. El operador verifica los parámetros.
- **Flujos alternativos:**
  - A1. Si la presentación local está en reposo, el operador la activa en el reservorio.
- **Excepciones:**
  - E1. Si alguna variable presenta error de lectura, el sistema indica explícitamente el estado de dato no disponible sin mostrar valores ficticios.
- **Postcondiciones:** El operador conoce el estado real del reservorio y de la calidad del agua.

## UC-05 – Consultar consumo hídrico y gasto estimado de insumo clorador

- **Objetivo:** Conocer el volumen de agua distribuido y el consumo acumulado de cloro para planificar compras de insumos y mantenimiento comunal.
- **Actor principal:** Consejo Directivo de la JASS (ST-03) · **Secundarios:** Operador de la JASS (ST-01)
- **Necesidad que satisface:** NE-04 (ST-03)
- **Precondiciones:** Existen registros históricos válidos de caudal y dosificación acumulada para el periodo consultado; el actor cuenta con acceso autorizado.
- **Disparador:** El Consejo Directivo necesita evaluar el consumo mensual o planificar la reposición de hipoclorito.
- **Flujo principal:**
  1. El Consejo Directivo solicita el resumen operativo seleccionando el periodo de interés.
  2. El sistema consolida los datos históricos de caudal, volumen almacenado y dosis aplicadas.
  3. Presenta el consumo diario/mensual de agua y el gasto estimado de insumo clorador.
- **Flujos alternativos:**
  - A1. Si existen intervalos sin conexión reciente, el sistema muestra los datos disponibles e indica el periodo pendiente de sincronización.
- **Excepciones:**
  - E1. Si no existen registros para el periodo seleccionado, informa la ausencia de datos sin estimar cifras ficticias.
- **Postcondiciones:** El Consejo Directivo dispone de información cuantitativa para la gestión presupuestal y logística de la JASS.

## UC-06 – Monitorear cumplimiento sanitario y generar reportes distritales

- **Objetivo:** Supervisar los indicadores de cloración diaria y calidad del agua de una o varias JASS del distrito para vigilancia sanitaria y asistencia técnica.
- **Actor principal:** Área Técnica Municipal - ATM (ST-05) · **Secundarios:** Centro de Salud / Autoridad Sanitaria (ST-04)
- **Necesidad que satisface:** NE-05, NE-06 (ST-04, ST-05)
- **Precondiciones:** La plataforma central dispone de registros históricos sincronizados y el actor institucional está autenticado.
- **Disparador:** La ATM o el Centro de Salud requiere evaluar el cumplimiento diario de cloro residual (0.5 - 1.0 mg/L) o emitir reportes periódicos.
- **Flujo principal:**
  1. El actor consulta el sistema y selecciona la estación JASS (o vista consolidada distrital) y el periodo.
  2. El sistema recupera los registros históricos validados.
  3. Presenta el porcentaje de cumplimiento diario, tendencias de cloro/turbidez y eventos críticos.
  4. El actor exporta el reporte institucional estructurado.
- **Flujos alternativos:**
  - A1. En la vista consolidada distrital, el sistema agrupa los indicadores de múltiples estaciones JASS permitiendo priorizar caseríos con menor cumplimiento.
- **Excepciones:**
  - E1. Si una estación no ha sincronizado datos recientes, el sistema marca claramente el desfase temporal en el reporte.
  - E2. Si el usuario no tiene permisos para una jurisdicción, deniega el acceso.
- **Postcondiciones:** Indicadores consultados y reporte institucional generado para fiscalización sanitaria y soporte técnico.

## UC-07 – Gestionar continuidad operativa y sincronización ante cortes de red

- **Objetivo:** Supervisar la continuidad del servicio en zonas rurales y asegurar la conservación y sincronización ordenada de datos tras interrupciones de conectividad.
- **Actor principal:** Personal de Soporte y Mantenimiento (ST-06) · **Secundarios:** Ninguno
- **Necesidad que satisface:** NE-07 (ST-06)
- **Precondiciones:** El sistema se encuentra desplegado en campo operando con autonomía energética.
- **Disparador:** Ocurre una interrupción en el enlace de comunicaciones o el personal técnico consulta el estado de continuidad del nodo.
- **Flujo principal:**
  1. Ante pérdida de conectividad, el sistema mantiene activo el control local y conserva cronológicamente los registros recientes.
  2. Al restablecerse el enlace, sincroniza automáticamente los registros pendientes en orden cronológico sin duplicados.
  3. El personal técnico consulta el estado de sincronización y continuidad operativa.
- **Flujos alternativos:**
  - A1. Si el corte de red supera la capacidad mínima de resguardo, el sistema aplica la política de retención definida (asunto por validar en la ficha).
- **Excepciones:**
  - E1. Si se detecta pérdida prolongada de comunicación o anomalía energética, el sistema registra la incidencia para intervención de mantenimiento en campo.
- **Postcondiciones:** Cero pérdida de registros dentro de la ventana de respaldo y trazabilidad íntegra tras la reconexión.
