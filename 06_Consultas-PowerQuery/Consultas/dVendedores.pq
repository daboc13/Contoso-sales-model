let
    // Carga la tabla de vendedores desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_Vendedor_Table = Source{[Item = "xerppasm_Vendedor", Kind = "Table"]}[Data],
    // Conserva solo las columnas necesarias para la dimensión final.
    #"Selected Columns" = Table.SelectColumns(
        xerppasm_Vendedor_Table, {"xerppasm_idvendedor", "xerppasm_nombrevendedor"}
    ),
    // Aplica tipos de datos a los campos que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns", {{"xerppasm_idvendedor", Int64.Type}, {"xerppasm_nombrevendedor", type text}}
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type", {{"xerppasm_idvendedor", "IdVendedor"}, {"xerppasm_nombrevendedor", "Vendedor"}}
    )
in
    #"Renamed Columns"
