# Resumen del modelo de Power BI

**Archivo / modelo abierto:** Contoso-Sales-Model_M01.pbix
**Conexión:** Power BI Desktop local

## Tablas (6)

### fVentas (13 columnas)
- IdAlbaran (Int64)
- IdProducto (Int64)
- IdVendedor (Int64)
- TCantidad (Int64)
- Precio_Unitario (Double)
- TCoste_Unitario (Double)
- TBruto (Double)
- TCoste (Double)
- TDescuento (Double)
- TNeto (Double)
- Fecha (DateTime)
- IdCliente (Int64)
- IdDireccion (Int64)

### dClientes (15 columnas)
- IdCliente (Int64)
- Cliente (String)
- Grupo Cliente (String)
- CIF (String)
- Contacto (String)
- Email (String)
- Teléfono (String)
- Dirección (String)
- Código Postal (String)
- Población (String)
- Provincia (String)
- País (String)
- Latitud (Double)
- Longitud (Double)
- Código País (String)

### dVendedores (2 columnas)
- IdVendedor (Int64)
- Vendedor (String)

### dProductos (7 columnas)
- IdProducto (Int64)
- Producto (String)
- Familia (String)
- SubFamilia (String)
- Modelo (String)
- Color (String)
- Foto (String)

### dDirección (8 columnas)
- IdDireccion (Int64)
- Código Postal (String)
- Población (String)
- Provincia (String)
- País (String)
- Código País (String)
- Latitud (Double)
- Longitud (Double)

### dVentas (5 columnas)
- Fecha (DateTime)
- IdAlbaran (Int64)
- IdCliente (Int64)
- IdDireccion (Int64)
- Documento (String)

## Relaciones (5)

1. `fVentas[IdAlbaran]` → `dVentas[IdAlbaran]`
   - Activa: sí
   - Cardinalidad: Many → One
   - Filtrado: OneDirection

2. `fVentas[IdProducto]` → `dProductos[IdProducto]`
   - Activa: sí
   - Cardinalidad: Many → One
   - Filtrado: OneDirection

3. `fVentas[IdVendedor]` → `dVendedores[IdVendedor]`
   - Activa: sí
   - Cardinalidad: Many → One
   - Filtrado: OneDirection

4. `fVentas[IdCliente]` → `dClientes[IdCliente]`
   - Activa: sí
   - Cardinalidad: Many → One
   - Filtrado: OneDirection

5. `fVentas[IdDireccion]` → `dDirección[IdDireccion]`
   - Activa: sí
   - Cardinalidad: Many → One
   - Filtrado: OneDirection

## Medidas

- No se encontraron medidas en el modelo.

## Observaciones generales

- El modelo tiene una estructura tipo estrella con la tabla de hechos `fVentas` y dimensiones de cliente, vendedor, producto, dirección y ventas.
- Todas las relaciones son activas y están configuradas en una sola dirección de filtrado.
