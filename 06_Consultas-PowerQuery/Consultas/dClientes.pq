let
    // Carga la tabla de clientes desde el libro de Excel.
    Source = Excel.Workbook(
        File.Contents(
            "C:\Users\USER\OneDrive\Documentos\JOSE DAVID 2023\Power_Platform\Inteligencia_Artificial\Laboratorio-de-Datos.xlsx.xlsx"
        ),
        null,
        true
    ),
    xerppasm_Clientes_Table = Source{[Item = "xerppasm_Clientes", Kind = "Table"]}[Data],
    // Conserva solo las columnas necesarias para la dimensión final.
    #"Selected Columns" = Table.SelectColumns(
        xerppasm_Clientes_Table,
        {
            "xerppasm_cif",
            "xerppasm_codigopais",
            "xerppasm_contacto",
            "xerppasm_cp",
            "xerppasm_direccion",
            "xerppasm_email",
            "xerppasm_grupocliente",
            "xerppasm_idcliente",
            "xerppasm_latitud",
            "xerppasm_longitud",
            "xerppasm_nombrecliente",
            "xerppasm_pais",
            "xerppasm_poblacion",
            "xerppasm_provincia",
            "xerppasm_telefono1"
        }
    ),
    // Aplica tipos de datos a los campos de origen que se mantienen en el modelo.
    #"Changed Type" = Table.TransformColumnTypes(
        #"Selected Columns",
        {
            {"xerppasm_cif", type text},
            {"xerppasm_codigopais", type text},
            {"xerppasm_contacto", type text},
            {"xerppasm_cp", type text},
            {"xerppasm_direccion", type text},
            {"xerppasm_email", type text},
            {"xerppasm_grupocliente", type text},
            {"xerppasm_idcliente", Int64.Type},
            {"xerppasm_latitud", type text},
            {"xerppasm_longitud", type text},
            {"xerppasm_nombrecliente", type text},
            {"xerppasm_pais", type text},
            {"xerppasm_poblacion", type text},
            {"xerppasm_provincia", type text},
            {"xerppasm_telefono1", type text}
        }
    ),
    // Renombra las columnas a nombres de negocio legibles.
    #"Renamed Columns" = Table.RenameColumns(
        #"Changed Type",
        {
            {"xerppasm_cif", "CIF"},
            {"xerppasm_codigopais", "Código País"},
            {"xerppasm_contacto", "Contacto"},
            {"xerppasm_cp", "Código Postal"},
            {"xerppasm_direccion", "Dirección"},
            {"xerppasm_email", "Email"},
            {"xerppasm_grupocliente", "Grupo Cliente"},
            {"xerppasm_idcliente", "IdCliente"},
            {"xerppasm_latitud", "Latitud"},
            {"xerppasm_longitud", "Longitud"},
            {"xerppasm_nombrecliente", "Cliente"},
            {"xerppasm_pais", "País"},
            {"xerppasm_poblacion", "Población"},
            {"xerppasm_provincia", "Provincia"},
            {"xerppasm_telefono1", "Telófono"}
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
        {
            "IdCliente",
            "Cliente",
            "Grupo Cliente",
            "CIF",
            "Contacto",
            "Email",
            "Telófono",
            "Dirección",
            "Código Postal",
            "Población",
            "Provincia",
            "País",
            "Latitud",
            "Longitud",
            "Código País"
        }
    )
in
    #"Reordered Columns"
