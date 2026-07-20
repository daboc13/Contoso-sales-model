let
    // Carga la tabla de cabecera de albaranes desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_AlbaranCabecera_Table = Source{[Item = "xerppasm_AlbaranCabecera", Kind = "Table"]}[Data],
    // Conserva solo las columnas necesarias para la dimensión final.
    #"Selected Columns" = Table.SelectColumns(
        xerppasm_AlbaranCabecera_Table,
        {
            "xerppasm_fechaalbaran",
            "xerppasm_idalbaran",
            "xerppasm_idcliente",
            "xerppasm_iddirecciondeenvio",
            "xerppasm_ndocumento"
        }
    ),
    // Aplica tipos de datos a los campos que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns",
        {
            {"xerppasm_fechaalbaran", type date},
            {"xerppasm_idalbaran", Int64.Type},
            {"xerppasm_idcliente", Int64.Type},
            {"xerppasm_iddirecciondeenvio", Int64.Type},
            {"xerppasm_ndocumento", type text}
        }
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type",
        {
            {"xerppasm_fechaalbaran", "Fecha"},
            {"xerppasm_idalbaran", "IdAlbaran"},
            {"xerppasm_idcliente", "IdCliente"},
            {"xerppasm_iddirecciondeenvio", "IdDireccion"},
            {"xerppasm_ndocumento", "Documento"}
        }
    )
in
    #"Renamed Columns"
