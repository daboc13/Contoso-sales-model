let
    // Ajusta esta ruta si mueves el archivo CSV.
    RutaArchivo = "c:\\Users\\USER\\OneDrive\\Documentos\\JOSE DAVID 2023\\Power_Platform\\Vibe coding BI\\Contoso sales model\\Función M para horizontalizar una jerarquía padre–hijo\\contoso_bikes_hierarchy_nodes.csv.csv",

    Source =
        Csv.Document(
            File.Contents(RutaArchivo),
            [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
        ),

    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),

    TiposBase =
        Table.TransformColumnTypes(
            Headers,
            {
                {"NodeID", type text},
                {"ParentNodeID", type text},
                {"NodeCode", type text},
                {"NodeName", type text}
            }
        ),

    Horizontalizada =
        fxHorizontalizarPadreHijo(
            TiposBase,
            "NodeID",
            "ParentNodeID",
            "NodeName",
            "NodeCode",
            "Nivel"
        ),

    // Reubica columnas de niveles al final para lectura mas clara.
    ColumnasOriginales = Table.ColumnNames(TiposBase),
    ColumnasNiveles =
        List.Select(
            Table.ColumnNames(Horizontalizada),
            each Text.StartsWith(_, "Nivel ") or Text.StartsWith(_, "Codigo Nivel ")
        ),
    OrdenFinal = ColumnasOriginales & List.Difference(ColumnasNiveles, ColumnasOriginales),
    Resultado = Table.ReorderColumns(Horizontalizada, OrdenFinal, MissingField.Ignore)
in
    Resultado
