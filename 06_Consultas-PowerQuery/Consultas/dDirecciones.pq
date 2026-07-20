let
    // Carga la tabla de direcciones desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_Direccion_Table = Source{[Item = "xerppasm_Direccion", Kind = "Table"]}[Data],
    // Promueve la primera fila como encabezados de columna.
    #"Promoted Headers" = Table.PromoteHeaders(xerppasm_Direccion_Table, [PromoteAllScalars = true]),
    // Conserva solo las columnas necesarias para la dimensión final.
    #"Selected Columns" = Table.SelectColumns(
        #"Promoted Headers",
        {
            "xerppasm_codigopais",
            "xerppasm_cp",
            "xerppasm_iddireccion",
            "xerppasm_latitud",
            "xerppasm_longitud",
            "xerppasm_pais",
            "xerppasm_poblacion",
            "xerppasm_provincia"
        }
    ),
    // Aplica tipos de datos a los campos que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns",
        {
            {"xerppasm_codigopais", type text},
            {"xerppasm_cp", type text},
            {"xerppasm_iddireccion", Int64.Type},
            {"xerppasm_latitud", type text},
            {"xerppasm_longitud", type text},
            {"xerppasm_pais", type text},
            {"xerppasm_poblacion", type text},
            {"xerppasm_provincia", type text}
        }
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type",
        {
            {"xerppasm_codigopais", "Código País"},
            {"xerppasm_cp", "Código Postal"},
            {"xerppasm_iddireccion", "IdDireccion"},
            {"xerppasm_latitud", "Latitud"},
            {"xerppasm_longitud", "Longitud"},
            {"xerppasm_pais", "País"},
            {"xerppasm_poblacion", "Población"},
            {"xerppasm_provincia", "Provincia"}
        }
    ),
    // Normaliza en un solo paso los separadores decimales de latitud y longitud.
    #"Normalized Coordinates" = Table.TransformColumns(
        #"Renamed Columns",
        {
            {"Latitud", each if _ = null then null else Text.Replace(Text.From(_), ".", ","), type text},
            {"Longitud", each if _ = null then null else Text.Replace(Text.From(_), ".", ","), type text}
        }
    ),
    // Convierte latitud y longitud a tipo numérico.
    #"Changed Type1" = Table.TransformColumnTypes(
        #"Normalized Coordinates", {{"Latitud", type number}, {"Longitud", type number}}
    ),
    // Define el orden final de presentación de los campos.
    #"Reordered Columns" = Table.ReorderColumns(
        #"Changed Type1",
        {"IdDireccion", "Código Postal", "Población", "Provincia", "País", "Código País", "Latitud", "Longitud"}
    )
in
    #"Reordered Columns"
