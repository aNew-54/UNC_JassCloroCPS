package JASS_C3_Contexto {
    doc /* C3 - Contexto del sistema JASS-Cloro-CPS (Perspectiva de Caja Negra).
           Fuentes: 01_documentacion/Ficha_Definición_Sistema.md
                    04_system_context/01_flujos_contexto.csv */

    // 1. Sistema de Interés (SoI): unidad única indivisible (Caja Negra)
    part def JASSCloroCPS {
        doc /* Sistema ciberfísico de cloración automatizada y supervisión de
               calidad de agua potable rural. No se descompone su interior. */
    }


    // 2. Actores humanos e institucionales externos (sincronizados con C1)

    part def <'ST-01'> OperadorJASS;
    part def <'ST-02'> UsuarioCaserio;
    part def <'ST-03'> ConsejoDirectivoJASS;
    part def <'ST-04'> CentroSalud;
    part def <'ST-05'> AreaTecnicaMunicipal;
    part def <'ST-06'> PersonalSoporte;


    // 3. Entidades físicas, insumos e infraestructura externa (Ficha Sec. 4)

    part def <'ENT-01'> CaptacionAguaCruda;
    part def <'ENT-02'> ReservorioRedDistribucion;
    part def <'ENT-03'> InsumoCloro;
    part def <'ENT-04'> EntornoSolar;
    part def <'ENT-05'> ServicioComunicacion;


    // 4. Definición de flujos que cruzan la frontera (Materia, Energía, Info)

    connection def FlujoContexto {
        end origen;
        end destino;
    }

    connection def FlujoMateria :> FlujoContexto;
    connection def FlujoEnergia :> FlujoContexto;
    connection def FlujoInformacion :> FlujoContexto;


    // 5. Ensamblaje del Contexto del Sistema (Frontera y conexiones)

    part contextoJASS {
        // Sistema de Interés
        part soi : JASSCloroCPS;

        // Stakeholders externos
        part st01_operador : OperadorJASS;
        part st02_usuarios : UsuarioCaserio;
        part st03_consejo : ConsejoDirectivoJASS;
        part st04_salud : CentroSalud;
        part st05_atm : AreaTecnicaMunicipal;
        part st06_soporte : PersonalSoporte;

        // Entorno físico e infraestructura externa
        part ent01_captacion : CaptacionAguaCruda;
        part ent02_reservorioRed : ReservorioRedDistribucion;
        part ent03_insumoCloro : InsumoCloro;
        part ent04_entornoSolar : EntornoSolar;
        part ent05_comunicacion : ServicioComunicacion;

        // --- Flujos de Materia (FL-01 a FL-04) ---
        connection <'FL-01'> fl01_ingresoAguaCruda : FlujoMateria
            connect ent01_captacion to soi {
            doc /* Agua cruda con caudal, nivel, temperatura, pH y turbidez variables. */
        }

        connection <'FL-02'> fl02_suministroCloro : FlujoMateria
            connect ent03_insumoCloro to soi {
            doc /* Solución de cloro disponible para dosificación proporcional. */
        }

        connection <'FL-03'> fl03_entregaAguaClorada : FlujoMateria
            connect soi to ent02_reservorioRed {
            doc /* Agua clorada en rango sanitario (0.5-1.0 mg/L) y desvío ante turbidez > 5 UNT. */
        }

        connection <'FL-04'> fl04_distribucionUsuarios : FlujoMateria
            connect ent02_reservorioRed to st02_usuarios {
            doc /* Agua segura para consumo humano entregada mediante la red existente. */
        }

        // --- Flujos de Energía (FL-05) ---
        connection <'FL-05'> fl05_energiaSolar : FlujoEnergia
            connect ent04_entornoSolar to soi {
            doc /* Aporte de radiación solar para operación autónoma en campo. */
        }

        // --- Flujos de Información: Entradas hacia el SoI (FL-06 a FL-10) ---
        connection <'FL-06'> fl06_accionesOperador : FlujoInformacion
            connect st01_operador to soi {
            doc /* Registro de recarga de cloro, verificación, atención de alertas y mantenimiento. */
        }

        connection <'FL-07'> fl07_consultaConsejo : FlujoInformacion
            connect st03_consejo to soi {
            doc /* Solicitud de reportes de consumo de agua y gasto de insumo de cloro. */
        }

        connection <'FL-08'> fl08_consultaSalud : FlujoInformacion
            connect st04_salud to soi {
            doc /* Consulta y auditoría de registros históricos trazables de calidad del agua. */
        }

        connection <'FL-09'> fl09_consultaATM : FlujoInformacion
            connect st05_atm to soi {
            doc /* Solicitud de indicadores consolidados de operación y calidad de la JASS. */
        }

        connection <'FL-10'> fl10_consultaSoporte : FlujoInformacion
            connect st06_soporte to soi {
            doc /* Consultas de diagnóstico técnico, continuidad y calibración. */
        }

        // --- Flujos de Información: Salidas desde el SoI y Red (FL-11 a FL-16B) ---
        connection <'FL-11'> fl11_alertasYEstadoOperador : FlujoInformacion
            connect soi to st01_operador {
            doc /* Estado del reservorio y alertas locales/remotas (cloro, turbidez, nivel). */
        }

        connection <'FL-12'> fl12_reportesConsejo : FlujoInformacion
            connect soi to st03_consejo {
            doc /* Reportes periódicos de consumo de agua y gasto de insumo de cloro. */
        }

        connection <'FL-13'> fl13_avisosEHistoricosSalud : FlujoInformacion
            connect soi to st04_salud {
            doc /* Avisos de incumplimiento sanitario e históricos trazables. */
        }

        connection <'FL-14'> fl14_indicadoresATM : FlujoInformacion
            connect soi to st05_atm {
            doc /* Indicadores consolidados de operación y calidad del agua. */
        }

        connection <'FL-15'> fl15_diagnosticoSoporte : FlujoInformacion
            connect soi to st06_soporte {
            doc /* Diagnóstico de interrupciones y datos locales retenidos sin pérdida. */
        }

        connection <'FL-16A'> fl16a_transmisionDatos : FlujoInformacion
            connect soi to ent05_comunicacion {
            doc /* Envío de tramas de telemetría, alertas remotas e históricos sincronizados. */
        }

        connection <'FL-16B'> fl16b_confirmacionEnlace : FlujoInformacion
            connect ent05_comunicacion to soi {
            doc /* Estado de disponibilidad del enlace y confirmaciones ACK de sincronización. */
        }
    }

  
    // 6. Vista del modelo para visualización y exportación en Syside
 
    view VistaContextoSistema {
        expose contextoJASS::*;
        expose contextoJASS::**;
    }
}