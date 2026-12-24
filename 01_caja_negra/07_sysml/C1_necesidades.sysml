package JASS_C1_Necesidades {
    doc /* C1 - Stakeholders y necesidades de JASS-Cloro-CPS (Caja Negra).
           Fuente: 02_stakeholders_needs/01_stakeholders_necesidades.csv */

    // Sistema de Interés: una sola unidad, sin componentes internos.
    part def JASSCloroCPS {
        doc /* Mantiene el agua del reservorio de la JASS clorada en el rango
               sanitario y avisa a tiempo cuando la calidad o la cantidad
               de agua están en riesgo. */
    }

    // Stakeholders (ST-01 a ST-06)
    part def <'ST-01'> OperadorJASS;
    part def <'ST-02'> UsuarioCaserio;
    part def <'ST-03'> ConsejoDirectivoJASS;
    part def <'ST-04'> CentroSalud;
    part def <'ST-05'> AreaTecnicaMunicipal;
    part def <'ST-06'> PersonalSoporte;

    // Plantilla común de las necesidades.
    // El sujeto (el sistema) se declara en cada necesidad como primer parámetro,
    // antes del stakeholder, como exige SysML v2.
    requirement def NecesidadStakeholder {
        attribute prioridad : ScalarValues::String;
    }

    // Necesidades (NE-01 a NE-07)
    requirement <'NE-01'> cloroEnRango : NecesidadStakeholder {
        doc /* Que el cloro residual libre se mantenga en el rango sanitario
               aunque varíe el caudal que ingresa al reservorio. */
        subject sistema : JASSCloroCPS;
        stakeholder operador : OperadorJASS;
        attribute :>> prioridad = "Alta";
    }

    requirement <'NE-02'> avisoOportuno : NecesidadStakeholder {
        doc /* Enterarse a tiempo, en el reservorio y a distancia, cuando el nivel
               está bajo, el cloro sale de rango o ingresa agua turbia. */
        subject sistema : JASSCloroCPS;
        stakeholder operador : OperadorJASS;
        attribute :>> prioridad = "Alta";
    }

    requirement <'NE-03'> aguaSegura : NecesidadStakeholder {
        doc /* Disponer de agua segura para consumo humano, sin turbidez excesiva
               ni olor o sabor fuerte a cloro. */
        subject sistema : JASSCloroCPS;
        stakeholder usuarios : UsuarioCaserio;
        attribute :>> prioridad = "Alta";
    }

    requirement <'NE-04'> consumoYGastoCloro : NecesidadStakeholder {
        doc /* Conocer el consumo de agua y el gasto de insumo de cloro para
               planificar compras y mantenimiento. */
        subject sistema : JASSCloroCPS;
        stakeholder consejo : ConsejoDirectivoJASS;
        attribute :>> prioridad = "Media";
    }

    requirement <'NE-05'> registrosTrazables : NecesidadStakeholder {
        doc /* Acceder a registros históricos trazables y recibir avisos de
               incumplimiento de cloro residual y turbidez. */
        subject sistema : JASSCloroCPS;
        stakeholder salud : CentroSalud;
        attribute :>> prioridad = "Alta";
    }

    requirement <'NE-06'> indicadoresConsolidados : NecesidadStakeholder {
        doc /* Disponer de indicadores consolidados de operación y calidad del
               agua de la JASS para brindar asistencia técnica. */
        subject sistema : JASSCloroCPS;
        stakeholder atm : AreaTecnicaMunicipal;
        attribute :>> prioridad = "Media";
    }

    requirement <'NE-07'> continuidadSinPerdida : NecesidadStakeholder {
        doc /* Identificar interrupciones del servicio sin perder los datos
               recientes, aun sin suministro eléctrico confiable ni
               comunicación continua. */
        subject sistema : JASSCloroCPS;
        stakeholder soporte : PersonalSoporte;
        attribute :>> prioridad = "Media";
    }

    // Vista de las necesidades (exportar a 08_exportaciones/C1_Vista_Necesidades.png).
    // Muestra solo las 7 necesidades; la relación con cada stakeholder
    // está en la matriz de 02_stakeholders_needs/.
    view VistaNecesidades {
        expose cloroEnRango;
        expose avisoOportuno;
        expose aguaSegura;
        expose consumoYGastoCloro;
        expose registrosTrazables;
        expose indicadoresConsolidados;
        expose continuidadSinPerdida;
    }
}
