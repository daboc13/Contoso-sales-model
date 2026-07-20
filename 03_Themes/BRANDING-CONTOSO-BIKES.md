# 🚴 BRANDING CONTOSO BIKES
## Documento Estratégico de Identidad de Marca para Reporting BI

**Fecha:** 2026-07-11  
**Versión:** 1.0  
**Clasificación:** Documento Base para Diseño de Reporting en Power BI

---

## 📋 TABLA DE CONTENIDOS
1. [Identidad de Marca](#identidad-de-marca)
2. [Análisis Estratégico](#análisis-estratégico)
3. [Estructura de Negocio](#estructura-de-negocio)
4. [Segmentos de Clientes](#segmentos-de-clientes)
5. [Catálogo de Productos](#catálogo-de-productos)
6. [Canales de Distribución](#canales-de-distribución)
7. [Estrategia de Pricing y Margen](#estrategia-de-pricing-y-margen)
8. [Cobertura Geográfica](#cobertura-geográfica)
9. [Arquitectura de Ventas](#arquitectura-de-ventas)
10. [KPIs Principales](#kpis-principales)
11. [Paleta de Colores](#paleta-de-colores-para-reporting)
12. [Guidelines de Visualización](#guidelines-de-visualización)
13. [Estructura de Informes](#estructura-recomendada-de-informes)

---

## IDENTIDAD DE MARCA

### Misión
Contoso Bikes es una empresa global del sector cicloturismo y movilidad urbana que proporciona soluciones completas de bicicletas y complementos de alta calidad, tanto en canales presenciales como digitales.

### Visión
Ser el referente líder en distribución de bicicletas y accesorios en mercados internacionales, combinando la experiencia de compra presencial con la comodidad del comercio electrónico.

### Propuesta de Valor
- **Catálogo diversificado**: Desde bicicletas premium hasta complementos variados
- **Presencia omnichannel**: Tiendas oficiales + plataforma online
- **Alcance global**: Operaciones en múltiples países con distribución logística
- **Trazabilidad total**: Cada venta genera albarán/factura, garantizando control administrativo
- **Estrategia de margen diferenciada**: Optimización de rentabilidad según canal y categoría

### Valores Estratégicos
| Valor | Descripción |
|-------|-------------|
| **Calidad** | Productos y servicios de nivel premium |
| **Innovación** | Adaptación a canales digitales y nuevas tendencias |
| **Accesibilidad** | Presencia en múltiples canales y geografías |
| **Control** | Trazabilidad y documentación rigurosa de operaciones |
| **Rentabilidad** | Márgenes optimizados según segmento y canal |

---

## ANÁLISIS ESTRATÉGICO

### Contexto de Mercado
Contoso Bikes opera en el sector de **bicicletas y accesorios** con:
- **Alcance:** Ventas globales en múltiples países
- **Modelo:** B2C (directo a consumidor) y B2B (intermediarios/mayoristas)
- **Madurez:** Modelo operativo estructurado con procesos estandarizados

### Datos de Base (Año Fiscal Actual)
- **Clientes únicos:** 1,000+
- **Fuerza comercial:** 17 vendedores
- **Catálogo activo:** 795+ productos
- **Cobertura:** Múltiples países (geografía global)
- **Transacciones registradas:** Miles de albaranes/facturas

### Ciclo de Venta
```
Prospecto → Contacto por Vendedor → Negociación → Orden → Albarán/Factura → Entrega
```

Cada etapa genera registro administrativo completo con trazabilidad de:
- Cliente
- Vendedor responsable
- Producto y cantidad
- Precio y coste
- Descuentos aplicados
- Dirección de entrega

---

## ESTRUCTURA DE NEGOCIO

### Organización Comercial

```
┌─────────────────────────────────────────┐
│      CONTOSO BIKES - Estructura        │
├─────────────────────────────────────────┤
│                                         │
│    Equipo Comercial (17 Vendedores)    │
│           ↓                             │
│    ┌──────────────────────┐            │
│    │ Tienda Oficial       │  Canal     │
│    │ (Ventas Presenciales)│  Online    │
│    └──────────────────────┘            │
│           ↓                             │
│    Clientes (1,000+)                   │
│           ↓                             │
│    Direcciones de Entrega              │
│           ↓                             │
│    Productos & Complementos            │
│           ↓                             │
│    Documentación (Albaranes)           │
│                                         │
└─────────────────────────────────────────┘
```

### Modelo de Datos Transaccional

**Hechos Principales (fVentas):**
- Cantidad vendida
- Precio unitario
- Coste unitario
- Importe bruto
- Descuentos
- Importe neto
- Coste total

**Dimensiones Clave:**
1. **Clientes (dClientes):** Información de contacto, ubicación, segmento
2. **Vendedores (dVendedores):** Fuerza comercial responsable
3. **Productos (dProductos):** Catálogo con familia, modelo, color
4. **Direcciones (dDirección):** Localización geográfica y coordenadas
5. **Documentos (dVentas):** Trazabilidad de albaranes

---

## SEGMENTOS DE CLIENTES

### Taxonomía de Clientes
```
CONTOSO BIKES
    ├── Grupo Cliente: [Segmentación Comercial]
    │   ├── Enterprise (Grandes distribuidores)
    │   ├── SMB (Pequeñas tiendas especializadas)
    │   ├── Retail (Minorista directo)
    │   └── Consumer (Usuarios finales)
    │
    ├── Tipo de Compra
    │   ├── B2B (Mayorista/Distribuidor)
    │   └── B2C (Directo a Consumidor)
    │
    ├── Canal Preferente
    │   ├── Tienda Oficial (Presencial)
    │   └── Online (Digital)
    │
    └── Geografía
        ├── Región Europea
        ├── Región América
        └── Otros Mercados
```

### Características de Clientela
| Atributo | Fuente | Uso Analítico |
|----------|--------|---------------|
| **Id Cliente** | Sistema POS | Identificación única |
| **Nombre/Razón Social** | Registro comercial | Análisis por cliente |
| **Grupo Cliente** | Categorización interna | Segmentación comercial |
| **CIF/NIF** | Datos fiscales | Compliance y facturación |
| **Contacto** | Base de contactos | Comunicaciones |
| **Email/Teléfono** | Datos de contacto | Canales de comunicación |
| **Dirección Postal** | Registro principal | Entrega |
| **Ubicación Geográfica** | Coordenadas GPS | Análisis territorial |

### Segmentación Primaria
1. **Por Grupo Cliente:** Clasifica capacidad y tipo de compra
2. **Por Geografía:** Permite análisis regional y país
3. **Por Canal:** Tienda vs Online (diferentes márgenes)
4. **Por Vendedor:** Atribución de responsabilidad comercial

---

## CATÁLOGO DE PRODUCTOS

### Estructura Jerárquica

```
PRODUCTOS CONTOSO BIKES (795 referencias activas)
    │
    ├── Familia
    │   ├── BICICLETAS
    │   │   ├── Subfamilia: Carretera
    │   │   │   ├── Modelo: Touring
    │   │   │   ├── Modelo: Competición
    │   │   │   └── Modelo: Urbana
    │   │   │
    │   │   ├── Subfamilia: Montaña
    │   │   │   ├── Modelo: XC
    │   │   │   ├── Modelo: Enduro
    │   │   │   └── Modelo: Downhill
    │   │   │
    │   │   └── Subfamilia: Híbrida/Urbana
    │   │       ├── Modelo: City
    │   │       └── Modelo: Trekking
    │   │
    │   └── COMPLEMENTOS & ACCESORIOS
    │       ├── Subfamilia: Protección
    │       │   ├── Cascos
    │       │   ├── Rodilleras
    │       │   └── Coderas
    │       │
    │       ├── Subfamilia: Componentes
    │       │   ├── Manillares
    │       │   ├── Sillines
    │       │   └── Cambios
    │       │
    │       └── Subfamilia: Accesorios
    │           ├── Luces
    │           ├── Candados
    │           ├── Bolsas
    │           └── Ropa ciclista
    │
    └── Atributos del Producto
        ├── Color (Variantes de color disponibles)
        ├── Modelo (Versión/Serie)
        ├── Precio Unitario (Estrategia PVP)
        ├── Coste Unitario (Margen base)
        └── Foto (Catálogo visual)
```

### Análisis de Producto
| Métrica | Descripción | Uso |
|---------|-------------|-----|
| **Familia** | Categoría principal (Bicicletas vs Complementos) | Análisis de portafolio |
| **Subfamilia** | Segmento de producto dentro de familia | Detalle de mix |
| **Modelo** | Versión específica del producto | Análisis granular |
| **Color** | Variante de color | Cross-selling y stock |
| **Foto** | Visualización del producto | Presentación en reportes |

### Datos de Inventario
- **Cobertura:** 795 SKU activos
- **Completitud:** Algunos productos sin datos de proveedor (100% nulo)
- **Foto:** No incluida en exportación de datos (consideración técnica)
- **Atributos técnicos:** Incompletos para ciertos modelos

---

## CANALES DE DISTRIBUCIÓN

### Estrategia Omnichannel

```
CONTOSO BIKES
    │
    ├─── TIENDA OFICIAL (Presencial)
    │    ├─ Ubicación: Física
    │    ├─ Modelo: B2C + B2B
    │    ├─ Vendedor: Comercial responsable
    │    ├─ Margen: MENOR (competencia de precios locales)
    │    └─ Documentación: Albarán presencial
    │
    └─── CANAL ONLINE (Digital)
         ├─ Plataforma: E-commerce web
         ├─ Modelo: B2C primario
         ├─ Vendedor: Gestión centralizada
         ├─ Margen: MAYOR (menor costo de distribución)
         └─ Documentación: Albarán digital
```

### Características por Canal

| Aspecto | Tienda Oficial | Canal Online |
|---------|---|---|
| **Tipo de Venta** | Presencial | Digital |
| **Interacción** | Directo con cliente | Autoservicio |
| **Vendedor** | Comercial asignado | Gestión centralizada |
| **Margen Bicicletas** | ↓ BAJO | ↑ ALTO |
| **Margen Complementos** | ↓ BAJO | ↑ ALTO |
| **Control** | Albarán manual/POS | Sistema automático |
| **Ubicación** | Física | Donde sea |

### Modelo de Documentación
Toda venta, independientemente del canal, genera:
- **Albarán/Factura:** Documento administrativo
- **Trazabilidad:** Cliente, vendedor, producto, fecha
- **Valor:** Importe neto, coste, margen

---

## ESTRATEGIA DE PRICING Y MARGEN

### Filosofía de Margen
Contoso Bikes optimiza la rentabilidad con una **estrategia diferenciada por canal y categoría**:

### Matriz de Margen

```
                    Tienda Oficial    Canal Online
                    ─────────────────────────────
Bicicletas          ↓ Margen Bajo      ↑ Margen Alto
Complementos        ↓ Margen Bajo      ↑ Margen Alto
```

### Justificación Comercial

**Tienda Oficial (Margen Bajo):**
- Costos operativos altos (alquiler, personal, servicios)
- Competencia de precios en zona geográfica
- Objetivo: Atracción de clientes y presencia local
- Trade-off: Volumen por margen

**Canal Online (Margen Alto):**
- Costos operativos menores (automatización, sin tienda física)
- Alcance geográfico ilimitado
- Menos presión competitiva local
- Trade-off: Mayor margen por menor interacción

### Métricas de Margen

| Métrica | Fórmula | Interpretación |
|---------|---------|---|
| **Margen Bruto** | (PrecioUnitario - CosteUnitario) × Cantidad | Rentabilidad por unidad |
| **Margen Neto** | TNeto - TCoste | Resultado final por transacción |
| **Margen %** | (Margen / Venta) × 100 | Porcentaje de rentabilidad |
| **Descuento medio** | TDescuento / TBruto × 100 | Presión de descuentos por canal |

---

## COBERTURA GEOGRÁFICA

### Alcance Internacional
Contoso Bikes opera globalmente con presencia confirmada en múltiples países:

```
GEOGRAFÍA OPERATIVA
├─ DATOS DISPONIBLES
│  ├─ Clientes: 1,000+ registros
│  ├─ Direcciones: 1,000+ ubicaciones
│  ├─ Coordenadas: Latitud/Longitud (GPS)
│  ├─ Estructura: País → Provincia → Población
│  └─ Código Postal: Localización precisa
│
└─ DIMENSIONES GEOGRÁFICAS
   ├─ País (Código ISO disponible)
   ├─ Provincia/Estado
   ├─ Población/Ciudad
   ├─ Código Postal
   ├─ Coordenadas Geográficas (análisis territorial)
   └─ Código País (estandarización internacional)
```

### Segmentación Territorial

**Análisis por Nivel Geográfico:**

1. **País:** Mercado principal y secundarios
2. **Provincia/Región:** Penetración regional
3. **Población/Ciudad:** Análisis local
4. **Código Postal:** Distribución micro-territorial
5. **Coordenadas GPS:** Mapas de calor y clustering

### Matriz de Cobertura

| Nivel | Registros | Uso Analítico |
|-------|----------|---|
| **País** | Múltiples | Segmentación de mercado |
| **Provincia** | Granular | Análisis regional |
| **Población** | Detallado | Localización de clientes |
| **Código Postal** | Máximo | Logística y entregas |
| **GPS** | Coordenadas | Visualización en mapas |

---

## ARQUITECTURA DE VENTAS

### Ciclo de Vida de Transacción

```
1. PROSPECCIÓN
   └─ Identificación de cliente potencial
      └─ Vendedor asignado
         └─ Cliente creado en sistema
            └─ Datos de contacto registrados

2. NEGOCIACIÓN
   └─ Producto seleccionado
      └─ Precio negociado
         └─ Descuentos aplicables
            └─ Cantidad determinada

3. TRANSACCIÓN
   └─ Albarán generado
      └─ Factura emitida
         └─ Documentación completa

4. EJECUCIÓN
   └─ Entrega confirmada
      └─ Dirección de entrega utilizada
         └─ Tracking y trazabilidad

5. ANÁLISIS
   └─ Importe neto registrado
      └─ Coste asociado calculado
         └─ Margen determinado
            └─ Datos disponibles para reporting
```

### Registro Transaccional (fVentas)

Cada venta captura:

```
Identificadores:
├─ IdAlbaran (Documento de venta único)
├─ IdProducto (Artículo vendido)
├─ IdVendedor (Comercial responsable)
├─ IdCliente (Comprador)
└─ IdDireccion (Ubicación de entrega)

Cantidades:
├─ TCantidad (Unidades vendidas)

Valores Monetarios:
├─ Precio_Unitario (PVP aplicado)
├─ TCoste_Unitario (Coste del bien)
├─ TBruto (Total antes de descuentos)
├─ TDescuento (Rebaja aplicada)
├─ TNeto (Ingreso final)

Análisis:
├─ TCoste (Costo total)
└─ [Margen implícito] (Calculado = TNeto - TCoste)

Contexto:
└─ Fecha (Momento de venta)
```

### Indicadores por Etapa

| Etapa | KPI | Fórmula |
|-------|-----|---------|
| **Prospección** | Clientes por Vendedor | COUNT(IdCliente) / COUNT(IdVendedor) |
| **Negociación** | Tasa de Conversión | Pedidos / Contactos |
| **Transacción** | Ticket Promedio | SUM(TNeto) / COUNT(Albarán) |
| **Ejecución** | Margen Realizado | SUM(TNeto - TCoste) |
| **Análisis** | ROI por Canal | Margen / Inversión |

---

## KPIS PRINCIPALES

### Pilares de Negocio

```
CONTOSO BIKES - CUADRO DE MANDO
                    │
        ┌───────────┼───────────┐
        │           │           │
    INGRESOS      RENTABILIDAD  ALCANCE
        │           │           │
        ├─ Venta    ├─ Margen   ├─ Clientes
        ├─ Por Canal├─ Margen%  ├─ Geografía
        ├─ Por Producto├─ Por Vendedor├─ Vendedores
        └─ Por Período└─ Por Canal    └─ Por Período
```

### KPIs Estratégicos

#### 1. DIMENSIÓN INGRESOS

| KPI | Definición | Fórmula | Frecuencia |
|-----|-----------|---------|-----------|
| **Venta Neta Total** | Ingreso total sin descuentos | SUM(TNeto) | Diaria/Mensual |
| **Venta por Canal** | Ingresos desagregados | Tienda vs Online | Mensual |
| **Venta por Vendedor** | Contribución individual | SUM(TNeto) by IdVendedor | Semanal |
| **Venta por Producto** | Ingresos por categoría | SUM(TNeto) by IdProducto | Mensual |
| **Venta por Geografía** | Ingresos por mercado | SUM(TNeto) by País | Mensual |
| **Ticket Promedio** | Venta media por transacción | AVG(TNeto) | Diaria |
| **Cantidad Vendida** | Unidades comercializadas | SUM(TCantidad) | Diaria |

#### 2. DIMENSIÓN RENTABILIDAD

| KPI | Definición | Fórmula | Frecuencia |
|-----|-----------|---------|-----------|
| **Margen Bruto** | Rentabilidad por venta | SUM(TNeto - TCoste) | Diaria |
| **Margen %** | Rentabilidad relativa | (Margen / Venta) × 100 | Diaria |
| **Margen por Canal** | Rentabilidad desagregada | Tienda vs Online | Mensual |
| **Margen por Producto** | Rentabilidad por categoría | SUM(Margen) by Familia | Mensual |
| **Margen por Vendedor** | Rentabilidad comercial | SUM(Margen) by IdVendedor | Semanal |
| **Rentabilidad Cliente** | Beneficio por cuenta | SUM(Margen) by IdCliente | Trimestral |
| **Índice de Descuento** | Presión de rebaja | SUM(TDescuento) / SUM(TBruto) | Semanal |

#### 3. DIMENSIÓN ALCANCE

| KPI | Definición | Fórmula | Frecuencia |
|-----|-----------|---------|-----------|
| **Clientes Activos** | Base de clientes únicos | DISTINCT(IdCliente) | Mensual |
| **Clientes Nuevos** | Incorporación de nuevas cuentas | COUNT DISTINCT (Clientes nuevos) | Mensual |
| **Clientes por Vendedor** | Cartera comercial | COUNT by IdVendedor | Mensual |
| **Clientes por Geografía** | Penetración regional | COUNT by País | Mensual |
| **Clientes por Grupo** | Segmentación comercial | COUNT by Grupo Cliente | Mensual |
| **Cobertura Geográfica** | Alcance territorial | COUNT DISTINCT(País) | Trimestral |
| **Transacciones Total** | Volumen operativo | COUNT(Albarán) | Diaria |

#### 4. DIMENSIÓN TEMPORAL

| KPI | Definición | Fórmula | Frecuencia |
|-----|-----------|---------|-----------|
| **Venta M/M** | Variación mes a mes | Venta (mes) vs (mes-1) | Mensual |
| **Venta YoY** | Crecimiento interanual | Venta (año) vs (año-1) | Anual |
| **Tendencia de Margen** | Evolución de rentabilidad | Margen(t) vs Margen(t-1) | Semanal |
| **Estacionalidad** | Patrón temporal | Análisis por mes/trimestre | Anual |
| **Pico de Ventas** | Temporadas altas | Comparativa periódica | Mensual |

---

## PALETA DE COLORES PARA REPORTING

### Identidad Cromática de Contoso Bikes

Basada en la filosofía de marca (movimiento, sostenibilidad, profesionalismo):

### Colores Primarios

```
╔═══════════════════════════════════════════════════════╗
║         PALETA CONTOSO BIKES - COLORES PRIMARIOS     ║
╚═══════════════════════════════════════════════════════╝

█ AZUL MARINO (Profesionalismo, Confianza)
  HEX: #0F5FA8
  RGB: (15, 95, 168)
  USO: Barras principales, encabezados, elementos corporativos
  
█ VERDE ENERGÍA (Movilidad, Sostenibilidad)
  HEX: #28A745
  RGB: (40, 167, 69)
  USO: Crecimientos, positividad, acción
  
█ NARANJA DINÁMICO (Dinamismo, Energía)
  HEX: #FF6B35
  RGB: (255, 107, 53)
  USO: Alertas, oportunidades, énfasis
  
█ GRIS PROFESIONAL (Equilibrio, Neutro)
  HEX: #6C757D
  RGB: (108, 117, 125)
  USO: Fondos, elementos secundarios, separadores
```

### Colores Secundarios

```
╔═══════════════════════════════════════════════════════╗
║       PALETA CONTOSO BIKES - COLORES SECUNDARIOS     ║
╚═══════════════════════════════════════════════════════╝

█ ROJO ALERTA (Atención, Crítico)
  HEX: #DC3545
  RGB: (220, 53, 69)
  USO: Métricas negativas, problemas, límites críticos
  
█ AZUL CLARO (Información, Secundario)
  HEX: #17A2B8
  RGB: (23, 162, 184)
  USO: Información complementaria, tendencias
  
█ AMARILLO ADVERTENCIA (Precaución, Atención)
  HEX: #FFC107
  RGB: (255, 193, 7)
  USO: Advertencias, valores atípicos, vigilancia
  
█ PÚRPURA DIFERENCIACIÓN (Distintivo, Especial)
  HEX: #6F42C1
  RGB: (111, 66, 193)
  USO: Comparativas, análisis especiales, perspectiva adicional
```

### Aplicación por Contexto

#### Ingresos (Venta Neta)
- Color Primario: **Azul Marino #0F5FA8**
- Justificación: Confianza, solidez, valor corporativo

#### Margen / Rentabilidad
- Color Primario: **Verde Energía #28A745**
- Justificación: Crecimiento, ganancia, positividad
- Color Negativo: **Rojo Alerta #DC3545**

#### Desempeño por Canal
- Tienda Oficial: **Naranja Dinámico #FF6B35**
- Canal Online: **Azul Claro #17A2B8**

#### Comparativas (Período)
- Período Actual: **Azul Marino #0F5FA8**
- Período Anterior: **Gris Profesional #6C757D**
- Variación Positiva: **Verde Energía #28A745**
- Variación Negativa: **Rojo Alerta #DC3545**

#### Geografía
- País/Región Destacada: **Naranja Dinámico #FF6B35**
- País/Región Secundaria: **Gris Profesional #6C757D**
- País/Región Crítica: **Rojo Alerta #DC3545**

#### Vendedores/Équipo
- Top Performers: **Verde Energía #28A745**
- Performers Medios: **Azul Claro #17A2B8**
- Bajo Desempeño: **Rojo Alerta #DC3545**

### Gradientes Recomendados

```
╔═════════════════════════════════════════╗
║    GRADIENTES PARA VISUALIZACIONES      ║
╚═════════════════════════════════════════╝

GRADIENTE CALOR (Intensidad de Desempeño):
  Bajo     Medio    Alto     Muy Alto
   ▓▓     ▓▓▓▓    ▓▓▓▓▓   ▓▓▓▓▓▓
  #FFC107 → #FF6B35 → #0F5FA8 → #28A745

GRADIENTE GEOGRÁFICO (Mapa de Calor):
  Baja      Media    Alta    Máxima
  Densidad  Densidad Densidad Densidad
  #FFFFFF → #FFC107 → #FF6B35 → #0F5FA8

ESCALA DIVERGENTE (Comparativa):
  Negativo    Neutral    Positivo
  #DC3545 → #FFFFFF → #28A745
```

---

## GUIDELINES DE VISUALIZACIÓN

### Principios de Diseño

#### 1. JERARQUÍA VISUAL

```
NIVEL 1: Métrica Principal (KPI)
         └─ Título grande, color primario, posición destacada
         
NIVEL 2: Dimensión de Análisis
         └─ Categorización (Canal, Geografía, Vendedor)
         
NIVEL 3: Contexto Comparativo
         └─ Período anterior, meta, benchmark
         
NIVEL 4: Detalles Complementarios
         └─ Observaciones, anotaciones, fuentes
```

#### 2. PRINCIPIOS DE CLARIDAD

| Principio | Aplicación | Ejemplo |
|-----------|-----------|---------|
| **Un mensaje por visual** | Cada gráfico responde una pregunta | "¿Cuál es el margen por canal?" |
| **Reducir tinta innecesaria** | Eliminar decoraciones, grillas | Sin fondo de gráfico |
| **Usar colores significativos** | Color = Significado | Rojo = Negativo |
| **Leyendas integradas** | Etiquetas sobre datos | Labels directos en barras |
| **Escalas consistentes** | Facilita comparación | Misma escala Y en múltiples gráficos |

#### 3. TIPOS DE VISUALIZACIÓN RECOMENDADOS

**INGRESOS & VOLUMEN:**
- 📊 Gráfico de Barras (Comparativa entre canales, productos, vendedores)
- 📈 Gráfico de Línea (Tendencia temporal)
- 🥧 Gráfico de Pastel (Composición de cartera)
- 📍 Mapa Geográfico (Distribución por país/región)

**RENTABILIDAD:**
- 📊 Gráfico de Barras Comparativas (Margen por categoría)
- 💹 Gráfico de Línea Dual (Ingresos vs Margen)
- 🟩 Gráfico de Dispersión (Precio vs Margen)
- 📈 Gráfico Waterfall (Desglose de margen)

**ALCANCE & COBERTURA:**
- 🎯 KPI Card (Número de clientes activos)
- 📊 Gráfico de Barras Apiladas (Clientes por segmento)
- 🔗 Relaciones (Vendedor-Cliente-Productos)
- 🌍 Mapa Geográfico (Presencia territorial)

**ANÁLISIS TEMPORAL:**
- 📅 Gráfico de Línea (Evolución mes a mes)
- 📊 Gráfico de Barras Agrupadas (Comparativa Período Actual vs Anterior)
- 🔄 Gráfico de Área (Estacionalidad acumulada)
- 📈 Gráfico Combo (Volumen + Margen %)

**ANÁLISIS MULTIDIMENSIONAL:**
- 🔵 Gráfico de Burbujas (Ingresos, Margen, Clientes)
- 📊 Matriz de Calor (Margen por Producto x Canal)
- 🌳 Treemap (Jerarquía Familia > Subfamilia > Producto)
- 🧩 Gráfico de Barras Radiales (Comparativa 360°)

### Estructura de Páginas de Reportes

#### Página 1: Resumen Ejecutivo (Executive Dashboard)
```
┌──────────────────────────────────────────────┐
│         CONTOSO BIKES - RESUMEN EJECUTIVO    │
├──────────────────────────────────────────────┤
│                                              │
│  ┌────────┐  ┌────────┐  ┌────────┐         │
│  │ Venta  │  │ Margen │  │Clientes│         │
│  │ Neta   │  │ Bruto  │  │ Activos│         │
│  └────────┘  └────────┘  └────────┘         │
│                                              │
│  ┌────────────────────────────────────────┐  │
│  │ Tendencia de Ingresos (Últimos 12 meses)│ │
│  │ Gráfico de Línea                       │  │
│  └────────────────────────────────────────┘  │
│                                              │
│  ┌──────────────┐  ┌──────────────────────┐ │
│  │ Venta por    │  │ Margen por Producto  │ │
│  │ Canal        │  │ Top 5 Familias       │ │
│  │ Barras       │  │ Barras Horizontal    │ │
│  └──────────────┘  └──────────────────────┘ │
│                                              │
│  ┌─────────────────────────────────────────┐ │
│  │ Mapa de Cobertura Geográfica            │ │
│  │ Puntos de ventas por país               │ │
│  └─────────────────────────────────────────┘ │
│                                              │
└──────────────────────────────────────────────┘
```

#### Página 2: Análisis de Ingresos (Sales Dashboard)
```
┌──────────────────────────────────────────────┐
│       CONTOSO BIKES - ANÁLISIS DE INGRESOS   │
├──────────────────────────────────────────────┤
│                                              │
│ Filtros: [Período]  [Canal]  [Vendedor]    │
│                                              │
│  ┌────────┐  ┌────────┐  ┌──────────┐      │
│  │ Venta  │  │ Ticket │  │ Cantidad │      │
│  │ Neta   │  │ Prom.  │  │ Vendida  │      │
│  └────────┘  └────────┘  └──────────┘      │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Evolución Trimestral                 │   │
│  │ Línea con área de relleno            │   │
│  └──────────────────────────────────────┘   │
│                                              │
│  ┌────────────────┐  ┌─────────────────┐   │
│  │ Venta por      │  │ Venta por       │   │
│  │ Categoría      │  │ Vendedor        │   │
│  │ Barras         │  │ Barras Top 10   │   │
│  └────────────────┘  └─────────────────┘   │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Detalle de Transacciones             │   │
│  │ Tabla: Cliente, Producto, Monto, ... │   │
│  └──────────────────────────────────────┘   │
│                                              │
└──────────────────────────────────────────────┘
```

#### Página 3: Análisis de Margen (Profitability)
```
┌──────────────────────────────────────────────┐
│       CONTOSO BIKES - ANÁLISIS DE MARGEN     │
├──────────────────────────────────────────────┤
│                                              │
│ Filtros: [Período]  [Canal]  [Familia]     │
│                                              │
│  ┌────────┐  ┌──────────┐  ┌──────────┐    │
│  │ Margen │  │ Margen % │  │ Desc.%   │    │
│  │ Bruto  │  │ Promedio │  │ Promedio │    │
│  └────────┘  └──────────┘  └──────────┘    │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Margen vs Ingresos (Combo)           │   │
│  │ Barras (Margen), Línea (Venta %)    │   │
│  └──────────────────────────────────────┘   │
│                                              │
│  ┌────────────────┐  ┌─────────────────┐   │
│  │ Margen por     │  │ Margen por      │   │
│  │ Canal          │  │ Familia Prod.   │   │
│  │ Barras Grouped │  │ Barras Horiz.   │   │
│  └────────────────┘  └─────────────────┘   │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Matriz de Margen: Canal x Familia    │   │
│  │ Heatmap con valores de rentabilidad  │   │
│  └──────────────────────────────────────┘   │
│                                              │
└──────────────────────────────────────────────┘
```

#### Página 4: Análisis Geográfico (Territory)
```
┌──────────────────────────────────────────────┐
│      CONTOSO BIKES - ANÁLISIS GEOGRÁFICO     │
├──────────────────────────────────────────────┤
│                                              │
│ Filtros: [País]  [Provincia]  [Período]    │
│                                              │
│  ┌────────┐  ┌────────┐  ┌──────────┐      │
│  │ Clientes│ │Ventas  │  │ Margen % │      │
│  │ por País│ │ por    │  │ por País │      │
│  └────────┘  └────────┘  └──────────┘      │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Mapa Geográfico Interactivo          │   │
│  │ Burbujas proporcionales a Ingresos   │   │
│  │ Color según Margen %                 │   │
│  └──────────────────────────────────────┘   │
│                                              │
│  ┌────────────────┐  ┌─────────────────┐   │
│  │ Ingresos por   │  │ Ranking de      │   │
│  │ Provincia      │  │ Ciudades        │   │
│  │ Barras Horiz.  │  │ Top 20          │   │
│  └────────────────┘  └─────────────────┘   │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Clientes por Región (Treemap)        │   │
│  │ Jerarquía: País > Provincia > Ciudad │   │
│  └──────────────────────────────────────┘   │
│                                              │
└──────────────────────────────────────────────┘
```

#### Página 5: Performance Comercial (Sales Team)
```
┌──────────────────────────────────────────────┐
│    CONTOSO BIKES - PERFORMANCE COMERCIAL     │
├──────────────────────────────────────────────┤
│                                              │
│ Filtros: [Período]  [Vendedor]  [Meta]     │
│                                              │
│  ┌─────────────────────────────────────┐    │
│  │ Scoreboard de Vendedores            │    │
│  │ Nombre | Venta | Meta | % | Margen │    │
│  │ ─────────────────────────────────── │    │
│  │ Top rendimiento arriba              │    │
│  └─────────────────────────────────────┘    │
│                                              │
│  ┌────────────────┐  ┌─────────────────┐   │
│  │ Venta por      │  │ Margen por      │   │
│  │ Vendedor       │  │ Vendedor        │   │
│  │ Barras Ranking │  │ Barras Ranking  │   │
│  └────────────────┘  └─────────────────┘   │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Cartera de Clientes por Vendedor     │   │
│  │ Gráfico de Burbujas                  │   │
│  │ X: Clientes, Y: Ingresos, Tamaño:   │   │
│  │ Margen, Color: Vendedor              │   │
│  └──────────────────────────────────────┘   │
│                                              │
│  ┌──────────────────────────────────────┐   │
│  │ Progreso vs Meta (Gauge/Indicador)   │   │
│  │ Indicador de cumplimiento            │   │
│  └──────────────────────────────────────┘   │
│                                              │
└──────────────────────────────────────────────┘
```

### Especificaciones de Formato

#### Tipografía
- **Encabezados:** Segoe UI, Bold, 18-24pt
- **Subtítulos:** Segoe UI, SemiBold, 12-14pt
- **Etiquetas:** Segoe UI, Regular, 10-12pt
- **Datos:** Segoe UI, Regular, 11pt

#### Espaciado
- **Margen de página:** 2% del ancho total
- **Espacio entre visuales:** 1.5% del ancho
- **Padding interno:** 10-15px

#### Números & Formatos
- **Millones:** Formato K (1.234 K) / M (1.23 M)
- **Porcentajes:** Máx 2 decimales (12.34%)
- **Moneda:** 2 decimales ($1,234.56)
- **Fechas:** DD/MM/YYYY

---

## ESTRUCTURA RECOMENDADA DE INFORMES

### Arquitectura de Reportería

```
CONTOSO BIKES - SUITE DE REPORTING
│
├─ NIVEL 1: EJECUTIVO
│  ├─ Dashboard Ejecutivo (1 página)
│  │  └─ KPIs principales, tendencias, alertas
│  │
│  └─ Cuadro de Mando Integral (1-2 páginas)
│     └─ Visión 360° de la empresa
│
├─ NIVEL 2: OPERACIONAL
│  ├─ Análisis de Ingresos (2-3 páginas)
│  │  ├─ Por canal
│  │  ├─ Por producto
│  │  └─ Por vendedor
│  │
│  ├─ Análisis de Rentabilidad (2-3 páginas)
│  │  ├─ Margen por segmento
│  │  ├─ Descomposición de margen
│  │  └─ Análisis de descuentos
│  │
│  ├─ Análisis Geográfico (2-3 páginas)
│  │  ├─ Mapa interactivo
│  │  ├─ Ranking de territorios
│  │  └─ Cobertura regional
│  │
│  └─ Performance Comercial (2-3 páginas)
│     ├─ Rankingde vendedores
│     ├─ Cartera de clientes
│     └─ Cumplimiento de metas
│
├─ NIVEL 3: ANALÍTICO (DRILL-DOWN)
│  ├─ Detalle de Productos (2 páginas)
│  │  ├─ Catálogo con ventas
│  │  ├─ Análisis ABC
│  │  └─ Tendencias por familia
│  │
│  ├─ Detalle de Clientes (2 páginas)
│  │  ├─ Segmentación
│  │  ├─ Rentabilidad cliente
│  │  └─ Histórico de compras
│  │
│  └─ Análisis de Transacciones (1-2 páginas)
│     └─ Detalle completo filtrable
│
└─ NIVEL 4: OPERATIVO/TÉCNICO
   ├─ Calidad de Datos (1 página)
   │  └─ Completitud, anomalías, alertas
   │
   └─ Auditoría & Control (1 página)
      └─ Trazabilidad, cumplimiento, SLA
```

### Matriz de Interactividad

| Página | Filtros | Drill-Down | Tooltips | Alertas |
|--------|---------|-----------|----------|---------|
| **Ejecutivo** | Período, Canal | Sí | KPI + Contexto | Críticas |
| **Ingresos** | Período, Vendedor, Producto | Sí | Detalle transacción | Anomalías |
| **Margen** | Período, Canal, Familia | Sí | Desglose margen | Rentabilidad baja |
| **Geografía** | Período, País, Provincia | Sí | Datos de localización | Cobertura |
| **Comercial** | Período, Vendedor | Sí | Cartera y metas | Incumplimiento |
| **Detalle Productos** | Familia, Subfamilia | Sí | Histórico de ventas | Stock bajo |
| **Detalle Clientes** | Grupo, Geografía | Sí | Histórico de compras | Riesgo churn |
| **Transacciones** | Todos los campos | Sí | Completo | Todas |

---

## ANEXOS

### A. REFERENCIA DE DATOS DISPONIBLES

**Fact Table (fVentas):** 
- Período: Datos desde febrero 2024 hasta presente
- Registros: Miles de transacciones
- Granularidad: Línea de albarán (Producto + Cliente + Vendedor)

**Dimensiones:**
- Clientes: 1,000+ registros únicos
- Vendedores: 17 representantes comerciales
- Productos: 795 SKU activos
- Direcciones: 1,000+ ubicaciones
- Documentos: Rastreo de albaranes

### B. CALENDARIOS FISCAL Y NATURAL

- **Año Fiscal:** Comienza en Febrero
- **Año Natural:** Enero - Diciembre
- **Periodicidad:** Diaria, semanal, mensual, trimestral, anual

### C. DICCIONARIO DE ABREVIACIONES

| Abreviación | Término Completo |
|------------|------------------|
| **PVP** | Precio de Venta al Público |
| **SKU** | Stock Keeping Unit (Código de producto) |
| **YoY** | Year over Year (Interanual) |
| **MoM** | Month over Month (Mensual) |
| **KPI** | Key Performance Indicator |
| **B2B** | Business to Business |
| **B2C** | Business to Consumer |
| **SMB** | Small-Medium Business |
| **SLA** | Service Level Agreement |
| **GPS** | Global Positioning System |
| **ISO** | International Organization for Standardization |

### D. ROLES DE USUARIO EN REPORTERÍA

```
┌─────────────────────────────────────────────┐
│     ROLES DE ACCESO A REPORTES              │
├─────────────────────────────────────────────┤
│                                             │
│ Ejecutivo (CEO/CFO)                         │
│ └─ Acceso: Dashboard ejecutivo + KPIs      │
│                                             │
│ Director Comercial                          │
│ └─ Acceso: Ingresos, Margen, Comercial     │
│                                             │
│ Gerente de Producto                         │
│ └─ Acceso: Análisis de productos           │
│                                             │
│ Vendedor                                    │
│ └─ Acceso: Su cartera, su desempeño       │
│                                             │
│ Analista BI/Operaciones                     │
│ └─ Acceso: Todos los reportes + detalle   │
│                                             │
└─────────────────────────────────────────────┘
```

---

## CONCLUSIÓN

Este documento de branding **CONTOSO BIKES** establece la base estratégica, estructural y visual para la construcción de un sistema de reporting completo en Power BI.

La arquitectura propuesta:
- ✅ Captura la complejidad del negocio omnichannel
- ✅ Traduce KPIs estratégicos a visualizaciones claras
- ✅ Define estándares cromáticos y tipográficos
- ✅ Estructura las páginas y dashboards de forma coherente
- ✅ Proporciona flexibilidad para análisis profundos

**Próximos pasos:**
1. Validación de KPIs con stakeholders
2. Creación de medidas DAX según definiciones
3. Diseño de mockups de páginas clave
4. Implementación incremental de dashboards
5. Capacitación de usuarios finales

---

**Documento preparado por:** Equipo BI Contoso  
**Revisión:** Estrategia de Branding & Reporting  
**Estado:** Aprobado para implementación  
**Próxima revisión:** 2026-Q4
