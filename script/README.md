
# Scripts de análisis de comunidades vegetales NEON

## 1. Descripción

Esta carpeta contiene los scripts desarrollados en R para el proyecto **"Exploración de la riqueza y distribución espacial de comunidades vegetales"**, correspondiente al curso de Visualización y Análisis de Datos Medioambientales.

Los scripts permiten importar, procesar, validar, analizar y visualizar registros de vegetación provenientes del **National Ecological Observatory Network (NEON)**.

El flujo de trabajo se desarrolló mediante RStudio, utilizando principalmente los paquetes `readr`, `dplyr`, `ggplot2`, `maps` y `leaflet`.

---

## 2. Organización de los scripts

| Script | Descripción |
|---|---|
| `01_importar_datos.R` | Importación de la base de datos NEON y creación del objeto `datos_plant_cover`. |
| `02_analisis_exploratorio.R` | Caracterización general de los registros y exploración de las variables disponibles. |
| `03_visualizacion_especies.R` | Análisis de frecuencia de especies y elaboración de visualizaciones. |
| `04_mapa_riqueza.R` | Cálculo de riqueza por unidad de muestreo y sitio NEON; representación espacial de los resultados mediante mapas. |
| `05_modelos_agrupados_neon.R` | Aplicación de procedimientos de agrupación y modelos estadísticos exploratorios. |
| `06_diccionario_validacion.R` | Elaboración de un diccionario de variables y aplicación de reglas de validación. |
| `07_exploracion_quarto_neon.qmd` | Documento Quarto utilizado para explorar y comunicar resultados durante el desarrollo del proyecto. |
| `08_cobertura_por_especie.R` | Comparación de cobertura vegetal entre las diez especies con mayor frecuencia de registros. |
| `09_patrones_espaciales_riqueza.R` | Exploración de la asociación entre latitud geográfica y riqueza mediana por sitio NEON. |

**Nota:** Los nombres de los archivos 02, 03, 05, 06 y 07 deben comprobarse con la versión actual de la carpeta, ya que algunos cambiaron durante el desarrollo del proyecto.

---

## 3. Principales procedimientos realizados

### 3.1. Importación y caracterización

Se utiliza el archivo `plant_cover.csv`, disponible en la carpeta `data/`, para crear el objeto `datos_plant_cover`.

Los procedimientos iniciales permiten:

- Identificar dimensiones de la base.
- Revisar nombres y tipos de variables.
- Caracterizar los registros disponibles.
- Identificar las especies con mayor frecuencia de aparición.

### 3.2. Preparación y validación

Se desarrollaron procedimientos para revisar la consistencia de la información, considerando:

- Identificación de valores faltantes (`NA`).
- Comprobación de tipos de datos.
- Validación de rangos de latitud y cobertura vegetal.
- Detección de registros que incumplen los criterios establecidos.

Estas revisiones permiten reconocer observaciones que requieren atención antes de desarrollar los análisis ecológicos.

### 3.3. Análisis de riqueza vegetal

La riqueza observada se calcula como el número de identificaciones taxonómicas distintas por combinación de `sitename` y `date`.

Posteriormente, los registros se agrupan por sitio NEON, utilizando la mediana como estadístico descriptivo de la riqueza.

Los resultados se representan mediante tablas, diagramas de cajas y mapas.

### 3.4. Análisis de cobertura vegetal

El script `08_cobertura_por_especie.R` permite comparar los porcentajes de cobertura registrados para las diez especies más frecuentes.

Se calculan los siguientes estadísticos:

- Número de registros válidos.
- Media y mediana de cobertura.
- Primer y tercer cuartil (Q1 y Q3).
- Rango intercuartílico (RIC).
- Valores mínimos y máximos.

La distribución de los registros se representa mediante diagramas de cajas (*boxplots*).

### 3.5. Análisis de patrones espaciales

Los scripts `04_mapa_riqueza.R` y `09_patrones_espaciales_riqueza.R` permiten explorar la distribución espacial de la riqueza vegetal.

Se consideran:

- Localización geográfica de los sitios NEON.
- Riqueza mediana por sitio.
- Número de combinaciones unidad-fecha evaluadas.
- Asociación entre latitud geográfica y riqueza mediana.
- Correlación de Spearman y ajuste lineal exploratorio.

Los resultados se presentan mediante mapas, gráficos de dispersión y tablas estadísticas.

---

## 4. Archivos generados

Los scripts desarrollados generan productos que se almacenan principalmente en las carpetas `figuras/` y `resultados/`.

| Script | Archivo generado | Tipo |
|---|---|---|
| 04 | `02_mapa_riqueza_neon.png` | Figura |
| 08 | `08_cobertura_por_especie.png` | Figura |
| 08 | `08_resumen_cobertura_especies.csv` | Tabla |
| 08 | `08_validacion_cobertura.csv` | Tabla |
| 09 | `09_patrones_latitud_riqueza.png` | Figura |
| 09 | `09_riqueza_latitud_sitios.csv` | Tabla |
| 09 | `09_resumen_asociacion_latitud.csv` | Tabla |

Los archivos adicionales generados por otros scripts se encuentran documentados en las carpetas correspondientes.

---

## 5. Paquetes utilizados

Los principales paquetes empleados durante el desarrollo del proyecto son:

| Paquete | Aplicación |
|---|---|
| `readr` | Importación y exportación de archivos CSV. |
| `dplyr` | Filtrado, agrupación y resumen de registros. |
| `ggplot2` | Elaboración de gráficos estadísticos. |
| `maps` | Representación de límites geográficos. |
| `leaflet` | Construcción de mapas interactivos. |
| `tibble` | Creación de tablas y diccionarios de validación. |
| `tidyr` | Organización y transformación de datos. |
| `purrr` | Aplicación de funciones a grupos de datos. |
| `broom` | Organización de resultados de modelos estadísticos. |

---

## 6. Ejecución de los scripts

Los scripts deben ejecutarse desde la carpeta principal del proyecto para conservar las rutas relativas.

El procedimiento comienza con la importación de los datos:

```r
source("script/01_importar_datos.R")
```

Posteriormente, se pueden ejecutar los análisis de interés.

Por ejemplo, para generar el mapa de riqueza:

```r
source("script/04_mapa_riqueza.R")
```

Para analizar la cobertura vegetal:

```r
source("script/08_cobertura_por_especie.R")
```

Para explorar los patrones latitudinales:

```r
source("script/09_patrones_espaciales_riqueza.R")
```

Los resultados generados se pueden consultar en las carpetas `figuras/` y `resultados/`.

---

## 7. Consideraciones metodológicas

Los análisis desarrollados tienen un carácter exploratorio y descriptivo.

La frecuencia de registros no equivale necesariamente a abundancia de individuos, mientras que la riqueza observada puede estar influida por las diferencias en esfuerzo y frecuencia de muestreo.

Asimismo, los análisis espaciales permiten reconocer asociaciones entre variables, pero no establecer relaciones causales.

Los procedimientos implementados proporcionan herramientas reproducibles para caracterizar y visualizar comunidades vegetales a partir de registros ecológicos.

---

## 8. Relación con la página Quarto

Los análisis y visualizaciones desarrollados en esta carpeta se utilizan para construir la página web del proyecto mediante Quarto.

El archivo `index.qmd`, ubicado en la raíz del repositorio, integra tablas, figuras, mapas interactivos y resultados estadísticos.

**Página web del proyecto:**

https://matt7uc.github.io/proyecto_final_comunidades_vegetales_neon/

---

[Volver al README principal](../README.md)

