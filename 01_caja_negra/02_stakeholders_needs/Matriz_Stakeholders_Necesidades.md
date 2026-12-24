# C1 – Matriz de stakeholders y necesidades

## Stakeholders

| ID | Stakeholder | Tipo | Relación con el sistema |
|---|---|---|---|
| ST-01 | Operador de la JASS | Primario | Opera el sistema a diario: recarga el cloro, verifica y atiende alertas |
| ST-02 | Usuarios del caserío (población) | Primario | Reciben el agua; no interactúan directamente con el sistema |
| ST-03 | Consejo Directivo de la JASS | Primario | Administra el servicio y decide compras y mantenimiento |
| ST-04 | Centro de Salud / autoridad sanitaria | Secundario | Vigila la calidad del agua |
| ST-05 | Área Técnica Municipal (ATM) | Secundario | Supervisa y brinda asistencia técnica a la JASS |
| ST-06 | Personal de soporte y mantenimiento | Secundario | Mantiene el sistema en funcionamiento |

## Necesidades

| ID | Stakeholder | Necesidad | Prioridad | Justificación | Fuente |
|---|---|---|---|---|---|
| NE-01 | ST-01 | Que el cloro residual libre se mantenga en el rango sanitario aunque varíe el caudal que ingresa al reservorio. | Alta | Evita la subcloración y la sobrecloración cuando cambia el caudal; el mínimo sanitario es 0.5 mg/L, mientras que el máximo es de 1.0 mg/L. | [1], [3] |
| NE-02 | ST-01 | Enterarse a tiempo, en el reservorio y a distancia, cuando el nivel está bajo, el cloro sale de rango o ingresa agua turbia. | Alta | Permite intervenir antes de que se afecte el suministro o la calidad del agua. | [1], [3] |
| NE-03 | ST-02 | Disponer de agua segura para consumo humano, sin turbidez excesiva ni olor o sabor fuerte a cloro. | Alta | Protege la salud de las familias y evita el rechazo del agua clorada; turbidez máxima 5 UNT. | [1], [3] |
| NE-04 | ST-03 | Conocer el consumo de agua y el gasto de insumo de cloro para planificar compras y mantenimiento. | Media | La JASS administra el servicio con sus propios recursos; planificar evita quedarse sin cloro. | [2], [3] |
| NE-05 | ST-04 | Acceder a registros históricos trazables y recibir avisos de incumplimiento de cloro residual y turbidez. | Alta | Facilita la vigilancia sanitaria y la prevención de enfermedades de origen hídrico. | [1] |
| NE-06 | ST-05 | Disponer de indicadores consolidados de operación y calidad del agua de la JASS para brindar asistencia técnica. | Media | La municipalidad supervisa y asiste a las organizaciones comunales del distrito. | [2] |
| NE-07 | ST-06 | Identificar interrupciones del servicio sin perder los datos recientes, aun sin suministro eléctrico confiable ni comunicación continua. | Media | Energía y comunicación intermitentes en zona rural; sin datos no se diagnostica la falla. | SUP-02, SUP-03 |

Prioridad: **Alta** = afecta la salud o la continuidad del servicio; **Media** = afecta la gestión o el soporte.
Los supuestos SUP-xx están en la ficha de definición (`01_documentacion/`).

## Referencias

[1] Ministerio de Salud, *Reglamento de la Calidad del Agua para Consumo Humano, D.S. N.° 031-2010-SA*. Lima, Perú: DIGESA, 2011.

[2] *Decreto Legislativo N.° 1280, Ley Marco de la Gestión y Prestación de los Servicios de Saneamiento*. Diario Oficial El Peruano, Lima, Perú, dic. 2016.

[3] Deutsche Gesellschaft für Internationale Zusammenarbeit (GIZ), *Manual para la cloración del agua en sistemas de abastecimiento de agua potable*. Lima, Perú: GIZ, 2017.
