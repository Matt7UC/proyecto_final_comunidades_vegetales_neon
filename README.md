# Patrones espaciales de composición, riqueza y cobertura vegetal: análisis exploratorio con datos NEON
**Autor:** Matías Rojas  
**Institución:** Pontificia Universidad Católica de Chile (UC)  
**Curso:** Visualización y Análisis de Datos Medioambientales.
**Área de estudio:** Ecología vegetal y visualización de datos espaciales.

---

## Resumen del proyecto

Este proyecto utiliza datos ecológicos obtenidos del **National Ecological Observatory Network (NEON)** para desarrollar un flujo de organización, análisis exploratorio y visualización de datos espaciales mediante RStudio. El trabajo se plantea como un ejercicio metodológico vinculado a mi futura investigación de tesis del **Magíster en Recursos Naturales de la Pontificia Universidad Católica de Chile**.

Para este ejercicio académico se utiliza una base de datos de vegetación de NEON que contiene registros de especies vegetales, cobertura y variables espaciales. A partir de esta información, se busca explorar patrones de riqueza, composición y cobertura vegetal, junto con su distribución geográfica, mediante la elaboración de gráficos y visualizaciones espaciales.

El propósito de este repositorio es **practicar la preparación, procesamiento, análisis exploratorio y visualización de datos ecológicos**, desarrollando herramientas que posteriormente puedan aplicarse al análisis de los datos obtenidos durante mi tesis de magíster.

Los datos utilizados corresponden a registros reales de NEON y no a mediciones de mi investigación. Por lo tanto, este ejercicio no busca evaluar directamente las hipótesis de la tesis, sino fortalecer las capacidades metodológicas necesarias para su desarrollo.

---

## 1. Introducción

La distribución espacial de las especies vegetales constituye un componente fundamental para comprender la organización y variabilidad de las comunidades vegetales. La composición florística, riqueza de especies y cobertura vegetal representan atributos ecológicos que permiten caracterizar las comunidades y explorar sus diferencias a lo largo de gradientes geográficos y ambientales.

En este contexto, el análisis de datos ecológicos georreferenciados permite identificar patrones de distribución de especies, reconocer diferencias entre localidades y representar espacialmente las características de la vegetación.

El presente proyecto tiene como propósito desarrollar un **análisis exploratorio de datos de comunidades vegetales**, utilizando información obtenida del **National Ecological Observatory Network (NEON)**, una plataforma de monitoreo ecológico de acceso abierto.

Mediante el lenguaje de programación **R** y el entorno **RStudio**, se busca explorar, procesar y visualizar información relacionada con la composición de especies, riqueza vegetal y cobertura, considerando su distribución espacial.

Este trabajo corresponde a una actividad académica del curso de Visualización y Análisis de Datos Medioambientales de la Pontificia Universidad Católica de Chile.

---

## 2. Objetivos

### 2.1. Objetivo general

Caracterizar de manera exploratoria la composición de especies, riqueza y cobertura vegetal, así como su distribución espacial, a partir de registros de vegetación de NEON mediante técnicas de procesamiento y visualización de datos en RStudio.

### 2.2. Objetivos específicos

1. **Explorar y caracterizar la base de datos**, identificando las principales variables ecológicas, espaciales y temporales disponibles.

2. **Describir la composición florística** de los registros analizados, identificando las especies presentes y sus frecuencias de aparición.

3. **Evaluar exploratoriamente la variación de la riqueza y cobertura vegetal** entre los sitios o unidades de muestreo disponibles.

4. **Representar espacialmente la distribución de los registros vegetales**, utilizando las coordenadas geográficas proporcionadas por la base de datos.

5. **Desarrollar visualizaciones gráficas y espaciales reproducibles**, que permitan comunicar e interpretar los principales patrones observados.

---

## 3. Preguntas exploratorias

El análisis se orienta a responder las siguientes preguntas:

- ¿Cuáles son las especies vegetales registradas con mayor frecuencia en la base de datos?

- ¿Cómo varía la riqueza de especies entre los distintos sitios o unidades de muestreo?

- ¿Qué diferencias se observan en los valores de cobertura vegetal entre las especies registradas?

- ¿Existen patrones espaciales identificables en la distribución de las especies vegetales?

- ¿Cómo se distribuyen geográficamente los registros de vegetación disponibles?

Estas preguntas tienen un carácter exploratorio y buscan identificar patrones descriptivos, sin establecer necesariamente relaciones causales.

---

## 4. Diccionario preliminar de datos

La base de datos utilizada contiene registros de vegetación acompañados de información taxonómica, espacial y temporal.

A continuación, se presentan las principales variables consideradas para el análisis.

### 4.1. Variables originales
| Variable       | Tipo     | Qué representa                                     | Ejemplo                    |
| -------------- | -------- | -------------------------------------------------- | -------------------------- |
| `species`      | Texto    | Nombre científico de la especie vegetal registrada | *Galactia elliottii* Nutt. |
| `lat`          | Numérica | Latitud de la parcela                              | `28.058282`                |
| `lon`          | Numérica | Longitud de la parcela                             | `-81.402874`               |
| `sitename`     | Texto    | Identificador del sitio, parcela y subparcela      | `DSNY_DSNY_017_32.4.1`     |
| `date`         | Fecha    | Fecha en que se realizó el muestreo                | `2019-11-04`               |
| `canopy_cover` | Numérica | Porcentaje de cobertura de esa especie             | `5`, `2`, `0.5`, etc.      |
| `uid`          | Texto    | Identificador único de cada registro               | `a3c11564-d4a2...`         |

---

## 5. Organización completa del repositorio

La siguiente estructura presenta los archivos
y carpetas que componen el proyecto.

```text
proyecto_final_comunidades_vegetales_neon/
├── data/
│   ├── plant_cover.csv
│   └── README.md
├── docs/
│   ├── figuras/
│   │   ├── 08_cobertura_por_especie.png
│   │   └── 09_patrones_latitud_riqueza.png
│   ├── script/
│   │   └── 07_exploracion_quarto_neon.html
│   ├── site_libs/
│   │   ├── bootstrap/
│   │   │   ├── bootstrap-icons.css
│   │   │   ├── bootstrap-icons.woff
│   │   │   ├── bootstrap.min.css
│   │   │   └── bootstrap.min.js
│   │   ├── clipboard/
│   │   │   └── clipboard.min.js
│   │   ├── htmlwidgets-1.6.4/
│   │   │   └── htmlwidgets.js
│   │   ├── jquery-3.6.0/
│   │   │   ├── jquery-3.6.0.js
│   │   │   ├── jquery-3.6.0.min.js
│   │   │   └── jquery-3.6.0.min.map
│   │   ├── leaflet-1.3.1/
│   │   │   ├── images/
│   │   │   │   ├── layers-2x.png
│   │   │   │   ├── layers.png
│   │   │   │   ├── marker-icon-2x.png
│   │   │   │   ├── marker-icon.png
│   │   │   │   └── marker-shadow.png
│   │   │   ├── leaflet.css
│   │   │   └── leaflet.js
│   │   ├── leaflet-binding-2.2.3/
│   │   │   └── leaflet.js
│   │   ├── leaflet-providers-3.0.0/
│   │   │   └── leaflet-providers.js
│   │   ├── leaflet-providers-plugin-2.2.3/
│   │   │   └── leaflet-providers-plugin.js
│   │   ├── leafletfix-1.0.0/
│   │   │   └── leafletfix.css
│   │   ├── proj4-2.6.2/
│   │   │   └── proj4.min.js
│   │   ├── Proj4Leaflet-1.0.1/
│   │   │   └── proj4leaflet.js
│   │   ├── quarto-html/
│   │   │   ├── anchor.min.js
│   │   │   ├── popper.min.js
│   │   │   ├── quarto-syntax-highlighting.css
│   │   │   ├── quarto.js
│   │   │   ├── tippy.css
│   │   │   └── tippy.umd.min.js
│   │   ├── quarto-nav/
│   │   │   ├── headroom.min.js
│   │   │   └── quarto-nav.js
│   │   ├── quarto-search/
│   │   │   ├── autocomplete.umd.js
│   │   │   ├── fuse.min.js
│   │   │   └── quarto-search.js
│   │   └── rstudio_leaflet-1.3.1/
│   │       ├── images/
│   │       │   └── 1px.png
│   │       └── rstudio_leaflet.css
│   ├── index.html
│   └── search.json
├── figuras/
│   ├── 01_frecuencia_relativa_especies.png
│   ├── 02_mapa_riqueza_neon.png
│   ├── 05_modelos_riqueza_latitud.png
│   ├── 08_cobertura_por_especie.png
│   ├── 09_patrones_latitud_riqueza.png
│   └── README.md
├── resultados/
│   ├── 08_resumen_cobertura_especies.csv
│   ├── 08_validacion_cobertura.csv
│   ├── 09_resumen_asociacion_latitud.csv
│   ├── 09_riqueza_latitud_sitios.csv
│   ├── frecuencia_especies.csv
│   ├── modelos_riqueza_latitud.csv
│   ├── README.md
│   └── riqueza_sitios.csv
├── script/
│   ├── 01_importar_datos.R
│   ├── 02_analisis_exploratorio.R
│   ├── 03_visualizacion_especies.R
│   ├── 04_mapa_riqueza.R
│   ├── 05_modelos_agrupados.R
│   ├── 06_diccionario_validacion.R
│   ├── 07_exploracion_quarto_neon.qmd
│   ├── 08_cobertura_por_especie.R
│   ├── 09_patrones_espaciales_riqueza.R
│   └── README.md
├── .gitignore
├── .RData
├── .Rhistory
├── _quarto.yml
├── index.qmd
├── proyecto_final_comunidades_vegetales_neon.Rproj
├── README.md
└── styles.css
```
---

## 6. Resultados del Proyecto
https://matt7uc.github.io/proyecto_final_comunidades_vegetales_neon/

---

## 7. Uso de inteligencia artificial (IA)

Durante el desarrollo del proyecto se utilizó **ChatGPT (GPT-6, OpenAI, 2026)** como herramienta de apoyo para la programación en R, revisión de código y resolución de errores.

Los análisis, resultados e interpretaciones fueron revisados durante el desarrollo del proyecto.

---

## 8. Fuente de datos

### 8.1. Procedencia

Los datos utilizados en este proyecto fueron obtenidos del **National Ecological Observatory Network (NEON)**.

NEON es una infraestructura de observación ecológica de Estados Unidos que recopila y publica información sobre biodiversidad, vegetación, suelos, clima y otros componentes de los ecosistemas.

La información se encuentra disponible públicamente y puede utilizarse para investigaciones científicas, actividades educativas y ejercicios de análisis de datos.

**Institución:** National Ecological Observatory Network (NEON).

**Portal oficial:** https://www.neonscience.org/

**Repositorio de datos:** https://data.neonscience.org/

---

## 9. Referencias y recursos

**National Ecological Observatory Network (NEON).**

Portal institucional:  
https://www.neonscience.org/

Portal de datos:  
https://data.neonscience.org/

Producto de referencia preliminar:  
https://data.neonscience.org/data-products/DP1.10058.001

Guía oficial de citación:  
https://www.neonscience.org/data/guidelines-policies/citing
