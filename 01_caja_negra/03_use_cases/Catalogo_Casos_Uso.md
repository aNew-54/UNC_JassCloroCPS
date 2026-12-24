# C2 – Catálogo de casos de uso

Fuente tabular: [`02_casos_uso.csv`](02_casos_uso.csv) · Especificaciones: [`Especificaciones_UC.md`](Especificaciones_UC.md) · Modelo: [`07_sysml/C2_casos_uso.sysml`](../07_sysml/C2_casos_uso.sysml) · Diagrama: [`08_exportaciones/C2_Vista_Casos_Uso.png`](../08_exportaciones/C2_Vista_Casos_Uso.png)

| ID | Caso de uso | Actor principal | Actores secundarios | Resultado esperado | Necesidad |
|---|---|---|---|---|---|
| UC-01 | Dosificar cloro automáticamente según caudal | Operador de la JASS (ST-01) | Ninguno | Agua desinfectada dentro del estándar sanitario lista para consumo y registro histórico almacenado. | NE-01, NE-03 |
| UC-02 | Desviar agua turbia ante eventos de lluvia | Operador de la JASS (ST-01) | Ninguno | El agua turbia queda desviada fuera del reservorio y la población queda protegida frente a sedimentos y patógenos asociados. | NE-03 |
| UC-03 | Gestionar alertas críticas locales y remotas | Operador de la JASS (ST-01) | Centro de Salud / Autoridad Sanitaria (ST-04) | Alerta emitida de inmediato en el reservorio, notificada remotamente (si hay enlace) y registrada en el historial. | NE-02, NE-05 |
| UC-04 | Consultar estado operativo en tiempo real en reservorio | Operador de la JASS (ST-01) | Ninguno | El operador conoce el estado real del reservorio y de la calidad del agua. | NE-02 |
| UC-05 | Consultar consumo hídrico y gasto estimado de insumo clorador | Consejo Directivo de la JASS (ST-03) | Operador de la JASS (ST-01) | El Consejo Directivo dispone de información cuantitativa para la gestión presupuestal y logística de la JASS. | NE-04 |
| UC-06 | Monitorear cumplimiento sanitario y generar reportes distritales | Área Técnica Municipal - ATM (ST-05) | Centro de Salud / Autoridad Sanitaria (ST-04) | Indicadores consultados y reporte institucional generado para fiscalización sanitaria y soporte técnico. | NE-05, NE-06 |
| UC-07 | Gestionar continuidad operativa y sincronización ante cortes de red | Personal de Soporte y Mantenimiento (ST-06) | Ninguno | Cero pérdida de registros dentro de la ventana de respaldo y trazabilidad íntegra tras la reconexión. | NE-07 |

Los usuarios del caserío (ST-02) reciben el agua, pero no interactúan directamente con el sistema: sus necesidades (NE-03) se atienden con UC-01 y UC-02.

Relaciones entre casos de uso: UC-01 y UC-02 activan UC-03 (alertas); UC-03 recurre a UC-07 cuando no hay conexión.
