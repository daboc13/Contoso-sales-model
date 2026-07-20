let
    // Carga la tabla de líneas de albarán desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_AlbaranLinea_Table = Source{[Item = "xerppasm_AlbaranLinea", Kind = "Table"]}[Data],
    // Conserva solo las columnas necesarias para la tabla de hechos.
    #"Selected Columns" = Table.SelectColumns(
        xerppasm_AlbaranLinea_Table,
        {
            "xerppasm_bruto",
            "xerppasm_cantidad",
            "xerppasm_costeunitario",
            "xerppasm_idalbaran",
            "xerppasm_idproducto",
            "xerppasm_idvendedor",
            "xerppasm_pu",
            "xerppasm_tcoste",
            "xerppasm_tdescuento",
            "xerppasm_tneto"
        }
    ),
    // Aplica tipos de datos a los campos que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns",
        {
            {"xerppasm_bruto", type number},
            {"xerppasm_cantidad", Int64.Type},
            {"xerppasm_costeunitario", type number},
            {"xerppasm_idalbaran", Int64.Type},
            {"xerppasm_idproducto", Int64.Type},
            {"xerppasm_idvendedor", Int64.Type},
            {"xerppasm_pu", type number},
            {"xerppasm_tcoste", type number},
            {"xerppasm_tdescuento", type number},
            {"xerppasm_tneto", type number}
        }
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type",
        {
            {"xerppasm_bruto", "TBruto"},
            {"xerppasm_cantidad", "TCantidad"},
            {"xerppasm_costeunitario", "TCoste_Unitario"},
            {"xerppasm_idalbaran", "IdAlbaran"},
            {"xerppasm_idproducto", "IdProducto"},
            {"xerppasm_idvendedor", "IdVendedor"},
            {"xerppasm_pu", "Precio_Unitario"},
            {"xerppasm_tcoste", "TCoste"},
            {"xerppasm_tdescuento", "TDescuento"},
            {"xerppasm_tneto", "TNeto"}
        }
    ),
    // Define el orden final de presentación de los campos.
    #"Reordered Columns" = Table.ReorderColumns(
        #"Renamed Columns",
        {
            "IdAlbaran",
            "IdProducto",
            "IdVendedor",
            "TCantidad",
            "Precio_Unitario",
            "TCoste_Unitario",
            "TBruto",
            "TCoste",
            "TDescuento",
            "TNeto"
        }
    ),
    // Enriquece la tabla con datos de cabecera de albarán (fecha, cliente, dirección).
    #"Merged Queries" = Table.NestedJoin(
        #"Reordered Columns", {"IdAlbaran"}, #"dVentas (3)", {"IdAlbaran"}, "dVentas", JoinKind.LeftOuter
    ),
    #"Expanded dVentas" = Table.ExpandTableColumn(
        #"Merged Queries", "dVentas", {"Fecha", "IdCliente", "IdDireccion"}, {"Fecha", "IdCliente", "IdDireccion"}
    )
in
    #"Expanded dVentas"
