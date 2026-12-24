# Matriz de trazabilidad

Fuente tabular: [`05_trazabilidad.csv`](05_trazabilidad.csv) · Relaciones en el modelo: [`07_sysml/C4_moe_trazabilidad.sysml`](../07_sysml/C4_moe_trazabilidad.sysml)

Une los cuatro artefactos: stakeholders y necesidades (C1), casos de uso (C2), interacciones externas del contexto (C3) y medidas de efectividad (C4).

## Matriz

| Stakeholder | Necesidad | Caso de uso | Interacción externa | MoE |
|---|---|---|---|---|
| ST-01 | NE-01 | UC-01 | FL-01, FL-02, FL-03, FL-06 | MOE-01 |
| ST-01 | NE-02 | UC-03, UC-04 | FL-11, FL-16A | MOE-04, MOE-09 |
| ST-02 | NE-03 | UC-01, UC-02 | FL-03, FL-04 | MOE-02, MOE-03 |
| ST-03 | NE-04 | UC-05 | FL-02, FL-07, FL-12 | MOE-05 |
| ST-04 | NE-05 | UC-03, UC-06 | FL-08, FL-13, FL-16A | MOE-06 |
| ST-05 | NE-06 | UC-06 | FL-09, FL-14, FL-16A | MOE-07 |
| ST-06 | NE-07 | UC-07 | FL-05, FL-10, FL-15, FL-16A, FL-16B | MOE-08 |

## Justificación de cada relación

- **NE-01 (ST-01):** El operador necesita el cloro en rango (NE-01); UC-01 ajusta la cloración con el agua cruda (FL-01) y el cloro (FL-02) que entran, entrega agua clorada (FL-03) y recibe las recargas del operador (FL-06). MOE-01 mide el cumplimiento del mínimo sanitario.
- **NE-02 (ST-01):** El operador necesita enterarse a tiempo (NE-02); UC-03 emite alertas y UC-04 le muestra el estado. Le llegan por FL-11 y, a distancia, por FL-16A. MOE-04 mide cuánto tarda el aviso y MOE-09 verifica la detección y aviso sin falsos negativos.
- **NE-03 (ST-02):** Los usuarios necesitan agua segura (NE-03). No interactúan con el sistema: la reciben por la red (FL-04) gracias a UC-01 (cloro en banda) y UC-02 (agua turbia desviada). MOE-02 y MOE-03 miden ambos resultados.
- **NE-04 (ST-03):** El consejo necesita conocer consumo y gasto de cloro (NE-04); lo pide (FL-07) y recibe el reporte (FL-12) en UC-05, que se basa en el cloro dosificado (FL-02). MOE-05 mide la exactitud del gasto reportado.
- **NE-05 (ST-04):** El Centro de Salud necesita registros trazables y avisos (NE-05); recibe avisos en UC-03 y consulta históricos en UC-06 por FL-08, FL-13 y FL-16A. MOE-06 mide la completitud del registro.
- **NE-06 (ST-05):** La ATM necesita indicadores consolidados (NE-06); los consulta en UC-06 (FL-09, FL-14), sincronizados por FL-16A. MOE-07 mide qué tan actuales son.
- **NE-07 (ST-06):** El soporte necesita continuidad sin pérdida de datos (NE-07); UC-07 la gestiona con la energía solar (FL-05), el diagnóstico (FL-10, FL-15) y la sincronización (FL-16A, FL-16B). MOE-08 mide los registros conservados.

## Elementos sin correspondencia directa

| Elemento | Situación | Explicación |
|---|---|---|
| ST-02 Usuarios del caserío | No aplica como actor | Reciben el agua, pero no interactúan con el sistema; su necesidad NE-03 se atiende con UC-01 y UC-02 y llega por FL-04. |
| ENT-01 a ENT-05 | No aplica en C1 | Son entorno, insumos e infraestructura externa, no stakeholders; aparecen solo en el contexto (C3) y se trazan a través de sus flujos. |
| FL-16B Confirmación de enlace | Indirecta | No la origina un stakeholder; sostiene NE-07 junto con FL-16A. |
| UC-06 en `03_use_cases/02_casos_uso.csv` | Pendiente | La fila quedó unida a UC-05; está en el catálogo, las especificaciones y el modelo. Se corrige en el issue #16. |

## Verificaciones realizadas

- Las 7 necesidades tienen al menos un caso de uso, una interacción externa y un MoE.
- Los 7 casos de uso satisfacen al menos una necesidad.
- Los 17 flujos de contexto (FL-01 a FL-16B) atienden al menos una necesidad.
- C2, C3 y C4 usan el mismo sistema y los mismos stakeholders de C1 (corrección del issue #15).