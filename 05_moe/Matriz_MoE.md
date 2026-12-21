# C4 – Matriz de medidas de efectividad (MoE)

Fuente tabular: [`04_medidas_efectividad.csv`](04_medidas_efectividad.csv) · Modelo: [`07_sysml/C4_moe_trazabilidad.sysml`](../07_sysml/C4_moe_trazabilidad.sysml)

Cada MoE evalúa, desde fuera del sistema, si se logra el resultado que espera un stakeholder. No mide componentes internos.

| ID | Medida de efectividad | Unidad | Criterio objetivo | Necesidad | Stakeholder | Casos de uso |
|---|---|---|---|---|---|---|
| MOE-01 | Muestras con cloro residual libre ≥ 0.5 mg/L | % | 100 % de las muestras del mes | NE-01 | ST-01 | UC-01 |
| MOE-02 | Tiempo con cloro residual libre dentro de 0.5–1.0 mg/L | % | 100 % evaluado en el mínimo sanitario (≥ 0.5 mg/L); límite máximo (≤ 1.0 mg/L) por aceptabilidad | NE-03 | ST-02 | UC-01, UC-02 |
| MOE-03 | Ingresos de agua con turbidez > 5 UNT desviados del reservorio | % | 100 % de los eventos, dentro de la autonomía (SUP-02) | NE-03 | ST-02 | UC-02 |
| MOE-04 | Tiempo entre un evento crítico y el aviso al operador | min | ≤ 1 min en el 100 % de los eventos críticos, sin excepciones | NE-02 | ST-01 | UC-03, UC-04 |
| MOE-05 | Diferencia entre el gasto de cloro reportado y el real | % | ≤ ±10 % | NE-04 | ST-03 | UC-05 |
| MOE-06 | Días con registro histórico completo y consultable | % | ≥ 95 % | NE-05 | ST-04 | UC-03, UC-06 |
| MOE-07 | Antigüedad máxima de los indicadores que consulta la ATM | h | ≤ 24 h | NE-06 | ST-05 | UC-06 |
| MOE-08 | Registros conservados y sincronizados tras una interrupción | % | ≥ 99 %, dentro de la autonomía (SUP-02, SUP-03) | NE-07 | ST-06 | UC-07 |
| MOE-09 | Eventos críticos detectados y avisados (cero falsos negativos) | % | 100 % de los eventos críticos | NE-02 | ST-01 | UC-03, UC-04 |

**Evento crítico** (MOE-04, MOE-09): cloro residual libre < 0.5 o > 1.0 mg/L, turbidez > 5 UNT o nivel bajo del reservorio.

## Justificación

- **MOE-01:** el mínimo sanitario es 0.5 mg/L de cloro residual libre. Aunque el reglamento tolera hasta 10 % de incumplimiento en la vigilancia (mínimo 90 % de las muestras) [1], el sistema no admite incumplimientos por tratarse de salud pública; la organización comunal debe desinfectar con cloro antes de distribuir [7].
- **MOE-02:** complementa a MOE-01. MOE-01 verifica el mínimo sanitario por muestreo; MOE-02 controla la estabilidad continua dentro de la banda. Bajo 0.5 mg/L el agua es insegura [1], por lo que el 100 % se evalúa en el piso sanitario. Sobre 1.0 mg/L no implica riesgo de toxicidad, pero afecta la aceptabilidad por olor y sabor [3], por lo que se mantiene como límite operativo superior deseable.
- **MOE-03:** 5 UNT es un límite máximo, no un promedio [1], y el agua turbia reduce la eficacia del cloro [3]. Se mantiene el 100 %, pero acotado a los eventos que ocurren mientras el sistema opera dentro de su autonomía energética (SUP-02).
- **MOE-04:** el monitoreo operativo solo es útil si permite tomar acciones correctivas a tiempo [8], y el control del cloro residual es una obligación que la organización comunal no puede delegar [7]. Un minuto deja al operador margen para actuar antes de que el agua fuera de rango llegue a la red; se exige en el 100 % de los eventos críticos, sin excepciones.
- **MOE-05:** la compra de cloro es uno de los principales costos de operación que debe cubrir la cuota familiar [6]; la JASS administra el servicio con sus propios recursos [2] y la dosis depende del consumo [3]. Un error mayor a ±10 % puede dejarla sin insumo.
- **MOE-06:** la vigilancia sanitaria necesita registros continuos y trazables de cloro residual y turbidez [1]; la organización comunal debe monitorear la calidad en el reservorio y en la red [7], y ese monitoreo debe quedar documentado [8].
- **MOE-07:** entre las funciones del Área Técnica Municipal están monitorear los indicadores de los servicios de saneamiento rural y brindar asistencia técnica [5], en el marco de [2]. Indicadores de más de un día ocultan fallas recientes.
- **MOE-08:** con energía y comunicación intermitentes (SUP-02, SUP-03), perder datos impide diagnosticar fallas y rompe la trazabilidad [8]. Se usa ≥ 99 % y se acota a la autonomía definida, porque un 100 % absoluto no es defendible ante cortes prolongados.
- **MOE-09:** complementa a MOE-04 exigiendo cero falsos negativos: todo evento crítico real debe ser detectado y avisado sin omisiones, porque no detectar uno compromete la salud o la continuidad del servicio [7], [8]. La tasa de falsos positivos y la precisión de los sensores quedan como MoP para Caja Blanca.

Todas las necesidades NE-01 a NE-07 tienen al menos un MoE. NE-02 tiene dos (oportunidad y detección completa de eventos críticos) y NE-03 tiene dos, porque «agua segura» depende tanto del cloro como de la turbidez.

## Referencias

[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.

[5] Ministerio de Vivienda, Construcción y Saneamiento, *Reglamento del Decreto Legislativo N.° 1280, D.S. N.° 019-2017-VIVIENDA*, art. 118. Diario Oficial El Peruano, Lima, Perú, 2017.

[6] Superintendencia Nacional de Servicios de Saneamiento (SUNASS), *Metodología para determinar el importe de la cuota familiar por la prestación de los servicios de saneamiento en el ámbito rural*, Res. N.° 028-2018-SUNASS-CD. Lima, Perú, 2018.

[7] Superintendencia Nacional de Servicios de Saneamiento (SUNASS), *Reglamento de Calidad de la Prestación de los Servicios de Saneamiento en el Ámbito Rural*, Res. N.° 015-2020-SUNASS-CD. Lima, Perú, 2020.

[8] World Health Organization, *Guidelines for Drinking-water Quality*, 4th ed. incorporating the 1st and 2nd addenda. Geneva, Switzerland: WHO, 2022.