let
    // Carga la tabla de productos desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_Productos_Table = Source{[Item = "xerppasm_Productos", Kind = "Table"]}[Data],
    // Conserva solo las columnas necesarias para la dimensión final.
    #"Selected Columns" = Table.SelectColumns(
        xerppasm_Productos_Table,
        {
            "xerppasm_color",
            "xerppasm_familia",
            "xerppasm_foto",
            "xerppasm_idproducto",
            "xerppasm_modelo",
            "xerppasm_nombreproducto",
            "xerppasm_subfamilia"
        }
    ),
    // Aplica tipos de datos a los campos que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns",
        {
            {"xerppasm_color", type text},
            {"xerppasm_familia", type text},
            {"xerppasm_foto", type text},
            {"xerppasm_idproducto", Int64.Type},
            {"xerppasm_modelo", type text},
            {"xerppasm_nombreproducto", type text},
            {"xerppasm_subfamilia", type text}
        }
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type",
        {
            {"xerppasm_color", "Color"},
            {"xerppasm_familia", "Familia"},
            {"xerppasm_foto", "Foto"},
            {"xerppasm_idproducto", "IdProducto"},
            {"xerppasm_modelo", "Modelo"},
            {"xerppasm_nombreproducto", "Producto"},
            {"xerppasm_subfamilia", "SubFamilia"}
        }
    ),
    // Define el orden final de presentación de los campos.
    #"Reordered Columns" = Table.ReorderColumns(
        #"Renamed Columns", {"IdProducto", "Producto", "Familia", "SubFamilia", "Modelo", "Color", "Foto"}
    )
in
    #"Reordered Columns"
