
# Resultados del análisis de comunidades vegetales NEON

## 1. Descripción

Esta carpeta contiene las tablas de resultados generadas mediante los scripts de R del proyecto **"Exploración de la riqueza y distribución espacial de comunidades vegetales"**.

Los archivos corresponden a estadísticas descriptivas, procedimientos de validación y análisis exploratorios de registros de vegetación provenientes del **National Ecological Observatory Network (NEON)**.

Los resultados permiten caracterizar la cobertura vegetal y explorar patrones espaciales de riqueza entre los sitios de monitoreo.

---

## 2. Archivos de resultados

| Archivo | Script de origen | Descripción |
|---|---|---|
| `08_resumen_cobertura_especies.csv` | `08_cobertura_por_especie.R` | Estadísticas descriptivas de cobertura para las diez especies más frecuentes. |
| `08_validacion_cobertura.csv` | `08_cobertura_por_especie.R` | Validación de registros de cobertura vegetal por especie. |
| `09_riqueza_latitud_sitios.csv` | `09_patrones_espaciales_riqueza.R` | Riqueza mediana, coordenadas y unidades de muestreo por sitio NEON. |
| `09_resumen_asociacion_latitud.csv` | `09_patrones_espaciales_riqueza.R` | Resultados de la correlación de Spearman y del ajuste lineal entre latitud y riqueza. |

Estos archivos se generan automáticamente al ejecutar los scripts correspondientes desde RStudio.

---

## 3. Análisis de cobertura vegetal

### 3.1. Estadísticas descriptivas por especie

**Archivo:** `08_resumen_cobertura_especies.csv`

Contiene los resultados del análisis de cobertura vegetal para las diez especies con mayor frecuencia de registros en la base NEON.

Se calcularon los siguientes estadísticos:

| Variable | Descripción |
|---|---|
| `species` | Nombre científico de la especie. |
| `n_validos` | Número de registros con cobertura válida. |
| `n_registros` | Número total de registros de la especie. |
| `media` | Cobertura promedio registrada. |
| `mediana` | Valor central de cobertura. |
| `Q1` | Primer cuartil de cobertura (25 %). |
| `Q3` | Tercer cuartil de cobertura (75 %). |
| `RIC` | Rango intercuartílico (Q3 - Q1). |
| `minimo` | Menor cobertura válida registrada. |
| `maximo` | Mayor cobertura válida registrada. |

Los resultados permiten comparar la tendencia central y dispersión de los valores de cobertura entre especies.

Las diferencias observadas son descriptivas y no representan necesariamente diferencias de abundancia de individuos.

### 3.2. Validación de cobertura vegetal

**Archivo:** `08_validacion_cobertura.csv`

Contiene los resultados del control de calidad aplicado a los registros de cobertura de las diez especies seleccionadas.

| Variable | Descripción |
|---|---|
| `species` | Especie vegetal evaluada. |
| `n_total` | Número total de registros. |
| `n_validos` | Registros con cobertura válida. |
| `n_faltantes` | Registros sin información de cobertura (`NA`). |
| `n_fuera_rango` | Registros con valores no finitos o fuera del intervalo de 0 a 100 %. |

Esta validación permite identificar observaciones que requieren revisión antes de desarrollar los análisis descriptivos.

Los registros faltantes o inválidos fueron excluidos de los cálculos de cobertura, conservando la base de datos original sin modificaciones.

---

## 4. Análisis de patrones espaciales de riqueza

### 4.1. Riqueza vegetal por sitio NEON

**Archivo:** `09_riqueza_latitud_sitios.csv`

Contiene un resumen de riqueza observada y ubicación geográfica para cada sitio de monitoreo NEON.

| Variable | Descripción |
|---|---|
| `sitio_neon` | Código identificador del sitio NEON. |
| `n_unidades_fecha` | Número de combinaciones unidad de muestreo-fecha evaluadas. |
| `n_unidades` | Número de unidades de muestreo distintas. |
| `riqueza_mediana` | Mediana de riqueza observada por sitio. |
| `riqueza_minima` | Menor riqueza registrada. |
| `riqueza_maxima` | Mayor riqueza registrada. |
| `latitud` | Latitud representativa del sitio. |
| `longitud` | Longitud representativa del sitio. |

La riqueza se calculó inicialmente como el número de identificaciones taxonómicas distintas por combinación de `sitename` y `date`.

Posteriormente, se obtuvo la mediana de riqueza por sitio NEON, permitiendo desarrollar comparaciones exploratorias entre localidades.

### 4.2. Asociación entre latitud y riqueza vegetal

**Archivo:** `09_resumen_asociacion_latitud.csv`

Contiene los resultados del análisis exploratorio de la relación entre latitud geográfica y riqueza mediana.

| Variable | Descripción |
|---|---|
| `n_sitios` | Número de sitios incluidos en el análisis. |
| `rho_spearman` | Coeficiente de correlación de Spearman. |
| `pendiente_lineal` | Pendiente estimada mediante regresión lineal. |
| `R2_lineal` | Coeficiente de determinación del modelo lineal. |

El análisis permite explorar la dirección e intensidad de la asociación entre la latitud y la riqueza mediana de especies.

En la versión analizada se obtuvo una correlación de Spearman de **ρ = -0,08**, correspondiente a una asociación monotónica negativa muy débil.

Este resultado no evidencia una tendencia monotónica latitudinal marcada entre los sitios analizados.

---

## 5. Consideraciones para la interpretación

Los resultados deben interpretarse considerando las características del conjunto de datos y el alcance exploratorio del proyecto.

- La riqueza observada puede estar influida por diferencias en el esfuerzo de muestreo.
- Las unidades de muestreo pueden presentar observaciones en diferentes fechas.
- La frecuencia de registros no equivale a abundancia de individuos.
- Los valores de cobertura corresponden a observaciones por especie y no necesariamente a la cobertura vegetal total de una unidad.
- Los análisis espaciales permiten identificar asociaciones, pero no establecer relaciones causales.
- La latitud constituye una variable geográfica y no explica por sí sola la heterogeneidad ambiental entre sitios.

---

## 6. Reproducibilidad de los resultados

Los archivos CSV pueden regenerarse mediante la ejecución de los scripts correspondientes, disponibles en la carpeta [`script/`](../script/).

**Análisis de cobertura vegetal:**

`script/08_cobertura_por_especie.R`

**Análisis de patrones espaciales:**

`script/09_patrones_espaciales_riqueza.R`

La base de datos original se encuentra disponible en la carpeta [`data/`](../data/).

Las visualizaciones generadas a partir de estos resultados se almacenan en la carpeta [`figuras/`](../figuras/).

---

## 7. Relación con la página web

Los resultados exportados se incorporan al archivo `index.qmd` mediante tablas, gráficos y pestañas interactivas.

La página web permite consultar los resultados de composición, riqueza, cobertura vegetal y distribución espacial.

**Website del proyecto:**

https://matt7uc.github.io/proyecto_final_comunidades_vegetales_neon/

---

## 8. Fuente de información

**National Ecological Observatory Network (NEON)**

Producto: *Plant presence and percent cover (DP1.10058.001)*.

https://data.neonscience.org/data-products/DP1.10058.001

Los resultados fueron elaborados con fines académicos mediante RStudio, utilizando registros ecológicos de NEON.

---

[Volver al README principal](../README.md)
