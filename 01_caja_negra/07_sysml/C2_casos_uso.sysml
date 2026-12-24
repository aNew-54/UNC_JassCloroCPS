package JASS_C2_CasosUso {
    doc /* C2 - Casos de uso de JASS-Cloro-CPS (Caja Negra).
           Actores y necesidades vienen de C1 (07_sysml/C1_necesidades.sysml).
           Especificaciones: 03_use_cases/Especificaciones_UC.md */

    private import JASS_C1_Necesidades::*;

    // Los usuarios del caserío (ST-02) reciben el agua pero no interactúan
    // directamente con el sistema: NE-03 se atiende con UC-01 y UC-02.

    use case def <'UC-01'> DosificarCloroSegunCaudal {
        doc /* Satisface: NE-01, NE-03. Si el cloro sale de rango, activa UC-03. */
        subject sistema : JASSCloroCPS;
        actor operador : OperadorJASS;
        objective {
            doc /* Mantener el cloro residual libre dentro del rango sanitario
                   (0.5 - 1.0 mg/L) ajustando la dosis al caudal de ingreso. */
        }
    }

    use case def <'UC-02'> DesviarAguaTurbia {
        doc /* Satisface: NE-03. Activa UC-03 al iniciar el desvío. */
        subject sistema : JASSCloroCPS;
        actor operador : OperadorJASS;
        objective {
            doc /* Proteger el agua almacenada evitando el ingreso de agua
                   con turbidez mayor a 5 UNT al reservorio. */
        }
    }

    use case def <'UC-03'> GestionarAlertasCriticas {
        doc /* Satisface: NE-02, NE-05. Sin conexión, recurre a UC-07. */
        subject sistema : JASSCloroCPS;
        actor operador : OperadorJASS;
        actor salud : CentroSalud;
        objective {
            doc /* Advertir a tiempo ante cloro fuera de rango, turbidez mayor
                   a 5 UNT o nivel del reservorio menor a 15 %. */
        }
    }

    use case def <'UC-04'> ConsultarEstadoReservorio {
        doc /* Satisface: NE-02 */
        subject sistema : JASSCloroCPS;
        actor operador : OperadorJASS;
        objective {
            doc /* Verificar en el reservorio el estado del agua y del servicio
                   sin depender de conexión a internet. */
        }
    }

    use case def <'UC-05'> ConsultarConsumoYGastoCloro {
        doc /* Satisface: NE-04 */
        subject sistema : JASSCloroCPS;
        actor consejo : ConsejoDirectivoJASS;
        actor operador : OperadorJASS;
        objective {
            doc /* Conocer el agua distribuida y el cloro consumido en un periodo
                   para planificar compras y mantenimiento. */
        }
    }

    use case def <'UC-06'> MonitorearCumplimientoSanitario {
        doc /* Satisface: NE-05, NE-06 */
        subject sistema : JASSCloroCPS;
        actor atm : AreaTecnicaMunicipal;
        actor salud : CentroSalud;
        objective {
            doc /* Supervisar el cumplimiento diario de cloro y la calidad del agua
                   de una o varias JASS del distrito y emitir reportes. */
        }
    }

    use case def <'UC-07'> GestionarContinuidadOperativa {
        doc /* Satisface: NE-07 */
        subject sistema : JASSCloroCPS;
        actor soporte : PersonalSoporte;
        objective {
            doc /* Asegurar la continuidad del servicio y conservar y sincronizar
                   los datos tras una interrupción de la comunicación. */
        }
    }

    // Vista del diagrama de casos de uso (exportar a 08_exportaciones/C2_Vista_Casos_Uso.png).
    // Expone cada caso de uso y sus actores por separado, para que Syside dibuje
    // a los actores como figuras conectadas a su caso de uso.
    view VistaCasosUso {
        expose DosificarCloroSegunCaudal;
        expose DosificarCloroSegunCaudal::operador;
        expose DesviarAguaTurbia;
        expose DesviarAguaTurbia::operador;
        expose GestionarAlertasCriticas;
        expose GestionarAlertasCriticas::operador;
        expose GestionarAlertasCriticas::salud;
        expose ConsultarEstadoReservorio;
        expose ConsultarEstadoReservorio::operador;
        expose ConsultarConsumoYGastoCloro;
        expose ConsultarConsumoYGastoCloro::consejo;
        expose ConsultarConsumoYGastoCloro::operador;
        expose MonitorearCumplimientoSanitario;
        expose MonitorearCumplimientoSanitario::atm;
        expose MonitorearCumplimientoSanitario::salud;
        expose GestionarContinuidadOperativa;
        expose GestionarContinuidadOperativa::soporte;
    }
}
