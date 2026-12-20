package JASS_C4_MoE {
    doc /* C4 - Medidas de efectividad (MoE) de JASS-Cloro-CPS (Caja Negra).
           Matriz: 05_moe/04_medidas_efectividad.csv y 05_moe/Matriz_MoE.md */

    private import JASS_C1_Necesidades::*;
    private import ScalarValues::Real;
    private import JASS_C2_CasosUso::*;

    // Sistema evaluado: el mismo sistema de C1, sin descomponer, con sus MoE
    // como atributos observables desde fuera.
    part def JASSCloroCPS_Efectividad :> JASSCloroCPS {
        attribute <'MOE-01'> pctMuestrasCloroMinimo : Real {
            doc /* Muestras con cloro residual libre >= 0.5 mg/L. Unidad: %. Criterio: 100 % de las muestras del mes. NE-01. */
        }
        attribute <'MOE-02'> pctTiempoCloroEnBanda : Real {
            doc /* Tiempo con cloro residual libre >= 0.5 mg/L (piso sanitario) y <= 1.0 mg/L (aceptabilidad). Unidad: %. Criterio: 100 % para el piso >= 0.5 mg/L (techo <= 1.0 mg/L: criterio por acordar). NE-03. */
        }
        attribute <'MOE-03'> pctAguaTurbiaDesviada : Real {
            doc /* Ingresos con turbidez > 5 UNT desviados del reservorio. Unidad: %. Criterio: 100 % de los eventos dentro de la autonomía (SUP-02). NE-03. */
        }
        attribute <'MOE-04'> minAvisoOperador : Real {
            doc /* Tiempo entre un evento crítico (cloro < 0.5 o > 1.0 mg/L, turbidez > 5 UNT o nivel bajo del reservorio) y el aviso al operador. Unidad: min. Criterio: <= 1 min en el 100 % de los eventos críticos, sin excepciones. NE-02. */
        }
        attribute <'MOE-05'> pctDifGastoCloro : Real {
            doc /* Diferencia absoluta entre el gasto de cloro reportado y el real. Unidad: %. Criterio: <= 10 %. NE-04. */
        }
        attribute <'MOE-06'> pctDiasRegistroCompleto : Real {
            doc /* Días con registro histórico completo y consultable. Unidad: %. Criterio: >= 95 %. NE-05. */
        }
        attribute <'MOE-07'> hAntiguedadIndicadores : Real {
            doc /* Antigüedad máxima de los indicadores que consulta la ATM. Unidad: h. Criterio: <= 24 h. NE-06. */
        }
        attribute <'MOE-08'> pctRegistrosConservados : Real {
            doc /* Registros conservados y sincronizados tras una interrupción. Unidad: %. Criterio: >= 99 % dentro de la autonomía (SUP-02, SUP-03). NE-07. */
        }
        attribute <'MOE-09'> pctEventosCriticosDetectados : Real {
            doc /* Eventos críticos detectados y avisados (cero falsos negativos). Unidad: %. Criterio: 100 %. La tasa de falsos positivos y la precisión de los sensores quedan como MoP para Caja Blanca. NE-02. */
        }
    }

    // Criterios de aceptación: cada MoE debe cumplir su valor objetivo.
    requirement def CriterioMoE {
        subject sistema : JASSCloroCPS_Efectividad;
    }

    requirement <'CA-01'> criterioMoe01 : CriterioMoE {
        doc /* MOE-01 = 100 % */
        require constraint { sistema.pctMuestrasCloroMinimo >= 100.0 }
    }
    requirement <'CA-02'> criterioMoe02 : CriterioMoE {
        doc /* MOE-02 = 100 % (piso >= 0.5 mg/L; techo <= 1.0 mg/L por acordar) */
        require constraint { sistema.pctTiempoCloroEnBanda >= 100.0 }
    }
    requirement <'CA-03'> criterioMoe03 : CriterioMoE {
        doc /* MOE-03 = 100 % (eventos dentro de la autonomía) */
        require constraint { sistema.pctAguaTurbiaDesviada >= 100.0 }
    }
    requirement <'CA-04'> criterioMoe04 : CriterioMoE {
        doc /* MOE-04 <= 1 min (100 % de los eventos críticos, sin excepciones) */
        require constraint { sistema.minAvisoOperador <= 1.0 }
    }
    requirement <'CA-05'> criterioMoe05 : CriterioMoE {
        doc /* MOE-05 <= 10 % */
        require constraint { sistema.pctDifGastoCloro <= 10.0 }
    }
    requirement <'CA-06'> criterioMoe06 : CriterioMoE {
        doc /* MOE-06 >= 95 % */
        require constraint { sistema.pctDiasRegistroCompleto >= 95.0 }
    }
    requirement <'CA-07'> criterioMoe07 : CriterioMoE {
        doc /* MOE-07 <= 24 h */
        require constraint { sistema.hAntiguedadIndicadores <= 24.0 }
    }
    requirement <'CA-08'> criterioMoe08 : CriterioMoE {
        doc /* MOE-08 >= 99 % (interrupciones dentro de la autonomía) */
        require constraint { sistema.pctRegistrosConservados >= 99.0 }
    }
    requirement <'CA-09'> criterioMoe09 : CriterioMoE {
        doc /* MOE-09 = 100 % (cero falsos negativos) */
        require constraint { sistema.pctEventosCriticosDetectados >= 100.0 }
    }

    // ===== Trazabilidad (06_trazabilidad/Matriz_Trazabilidad.md) =====

    // Criterio de MoE -> necesidad que evalúa
    dependency from criterioMoe01 to cloroEnRango;
    dependency from criterioMoe02 to aguaSegura;
    dependency from criterioMoe03 to aguaSegura;
    dependency from criterioMoe04 to avisoOportuno;
    dependency from criterioMoe05 to consumoYGastoCloro;
    dependency from criterioMoe06 to registrosTrazables;
    dependency from criterioMoe07 to indicadoresConsolidados;
    dependency from criterioMoe08 to continuidadSinPerdida;
    dependency from criterioMoe09 to avisoOportuno;

    // Caso de uso (C2) -> necesidad que satisface (C1)
    dependency from DosificarCloroSegunCaudal to cloroEnRango;
    dependency from DosificarCloroSegunCaudal to aguaSegura;
    dependency from DesviarAguaTurbia to aguaSegura;
    dependency from GestionarAlertasCriticas to avisoOportuno;
    dependency from GestionarAlertasCriticas to registrosTrazables;
    dependency from ConsultarEstadoReservorio to avisoOportuno;
    dependency from ConsultarConsumoYGastoCloro to consumoYGastoCloro;
    dependency from MonitorearCumplimientoSanitario to registrosTrazables;
    dependency from MonitorearCumplimientoSanitario to indicadoresConsolidados;
    dependency from GestionarContinuidadOperativa to continuidadSinPerdida;

    // Flujo de contexto (C3) -> necesidad que atiende (C1)
    dependency from JASS_C3_Contexto::contextoJASS::fl01_ingresoAguaCruda to cloroEnRango;
    dependency from JASS_C3_Contexto::contextoJASS::fl01_ingresoAguaCruda to avisoOportuno;
    dependency from JASS_C3_Contexto::contextoJASS::fl02_suministroCloro to cloroEnRango;
    dependency from JASS_C3_Contexto::contextoJASS::fl02_suministroCloro to consumoYGastoCloro;
    dependency from JASS_C3_Contexto::contextoJASS::fl03_entregaAguaClorada to cloroEnRango;
    dependency from JASS_C3_Contexto::contextoJASS::fl03_entregaAguaClorada to aguaSegura;
    dependency from JASS_C3_Contexto::contextoJASS::fl04_distribucionUsuarios to aguaSegura;
    dependency from JASS_C3_Contexto::contextoJASS::fl05_energiaSolar to continuidadSinPerdida;
    dependency from JASS_C3_Contexto::contextoJASS::fl06_accionesOperador to cloroEnRango;
    dependency from JASS_C3_Contexto::contextoJASS::fl06_accionesOperador to avisoOportuno;
    dependency from JASS_C3_Contexto::contextoJASS::fl07_consultaConsejo to consumoYGastoCloro;
    dependency from JASS_C3_Contexto::contextoJASS::fl08_consultaSalud to registrosTrazables;
    dependency from JASS_C3_Contexto::contextoJASS::fl09_consultaATM to indicadoresConsolidados;
    dependency from JASS_C3_Contexto::contextoJASS::fl10_consultaSoporte to continuidadSinPerdida;
    dependency from JASS_C3_Contexto::contextoJASS::fl11_alertasYEstadoOperador to avisoOportuno;
    dependency from JASS_C3_Contexto::contextoJASS::fl12_reportesConsejo to consumoYGastoCloro;
    dependency from JASS_C3_Contexto::contextoJASS::fl13_avisosEHistoricosSalud to registrosTrazables;
    dependency from JASS_C3_Contexto::contextoJASS::fl14_indicadoresATM to indicadoresConsolidados;
    dependency from JASS_C3_Contexto::contextoJASS::fl15_diagnosticoSoporte to continuidadSinPerdida;
    dependency from JASS_C3_Contexto::contextoJASS::fl16a_transmisionDatos to avisoOportuno;
    dependency from JASS_C3_Contexto::contextoJASS::fl16a_transmisionDatos to registrosTrazables;
    dependency from JASS_C3_Contexto::contextoJASS::fl16a_transmisionDatos to indicadoresConsolidados;
    dependency from JASS_C3_Contexto::contextoJASS::fl16a_transmisionDatos to continuidadSinPerdida;
    dependency from JASS_C3_Contexto::contextoJASS::fl16b_confirmacionEnlace to continuidadSinPerdida;

    // Vista de las MoE (exportar a 08_exportaciones/C4_Vista_MoE.png)
    view VistaMoE {
        expose JASSCloroCPS_Efectividad;
    }
}