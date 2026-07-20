let
    fxHorizontalizarPadreHijo = (
        Tabla as table,
        ColumnaId as text,
        ColumnaPadreId as text,
        ColumnaNombre as text,
        ColumnaCodigo as text,
        optional PrefijoNivel as nullable text
    ) as table =>
        let
            Prefijo = if PrefijoNivel = null or Text.Trim(PrefijoNivel) = "" then "Nivel" else Text.Trim(
                PrefijoNivel
            ),
            // Valida que la tabla tenga las columnas minimas requeridas.
            ColumnasRequeridas = {ColumnaId, ColumnaPadreId, ColumnaNombre, ColumnaCodigo},
            Faltantes = List.Difference(ColumnasRequeridas, Table.ColumnNames(Tabla)),
            _ValidaColumnas =
                if List.Count(Faltantes) > 0 then
                    error "Faltan columnas requeridas: " & Text.Combine(Faltantes, ", ")
                else
                    null,
            // Normaliza llaves a texto para asegurar comparacion consistente.
            BaseTipada = Table.TransformColumns(
                Tabla,
                {
                    {ColumnaId, each if _ = null then null else Text.From(_), type text},
                    {
                        ColumnaPadreId,
                        each if _ = null or Text.Trim(Text.From(_)) = "" then null else Text.From(_),
                        type text
                    },
                    {ColumnaNombre, each if _ = null then null else Text.From(_), type text},
                    {ColumnaCodigo, each if _ = null then null else Text.From(_), type text}
                }
            ),
            Filas = List.Buffer(Table.ToRecords(BaseTipada)),
            // Crea un indice en memoria: Id -> fila.
            Indice = List.Accumulate(
                Filas,
                [],
                (estado as record, fila as record) as record =>
                    let
                        IdActual = Record.Field(fila, ColumnaId)
                    in
                        if IdActual = null or Record.HasFields(estado, IdActual) then
                            estado
                        else
                            Record.AddField(estado, IdActual, fila)
            ),
            // Devuelve ruta completa de ancestros desde raiz hasta nodo actual.
            ConstruirRuta = (IdActual as nullable text, Visitados as list) as list =>
                if IdActual = null then
                    {}
                else if List.Contains(Visitados, IdActual) then
                    error "Se detecto un ciclo en la jerarquia para el Id: " & IdActual
                else if not Record.HasFields(Indice, IdActual) then
                    {}
                else
                    let
                        FilaActual = Record.Field(Indice, IdActual),
                        PadreActual = Record.Field(FilaActual, ColumnaPadreId),
                        RutaPadres = @ConstruirRuta(PadreActual, Visitados & {IdActual}),
                        NodoActual = [
                            Id = IdActual,
                            Nombre = Record.Field(FilaActual, ColumnaNombre),
                            Codigo = Record.Field(FilaActual, ColumnaCodigo)
                        ]
                    in
                        RutaPadres & {NodoActual},
            ConRuta = Table.AddColumn(
                BaseTipada, "__RutaJerarquia", each ConstruirRuta(Record.Field(_, ColumnaId), {}), type list
            ),
            MaxNiveles =
                if Table.RowCount(ConRuta) = 0 then
                    0
                else
                    List.Max(List.Transform(ConRuta[__RutaJerarquia], each List.Count(_))),
            // Genera columnas dinamicas: Nivel 1, Codigo Nivel 1, ..., Nivel N, Codigo Nivel N.
            ConNiveles = List.Accumulate(
                {1..MaxNiveles},
                ConRuta,
                (estado as table, nivel as number) as table =>
                    let
                        NombreNivel = Prefijo & " " & Text.From(nivel),
                        CodigoNivel = "Codigo " & Prefijo & " " & Text.From(nivel),
                        AgregaNombre = Table.AddColumn(
                            estado, NombreNivel, each try[__RutaJerarquia]{nivel - 1}[Nombre] otherwise null, type text
                        ),
                        AgregaCodigo = Table.AddColumn(
                            AgregaNombre,
                            CodigoNivel,
                            each try[__RutaJerarquia]{nivel - 1}[Codigo] otherwise null,
                            type text
                        )
                    in
                        AgregaCodigo
            ),
            Resultado = Table.RemoveColumns(ConNiveles, {"__RutaJerarquia"})
        in
            Resultado
in
    fxHorizontalizarPadreHijo
