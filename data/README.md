
# Datos de vegetación NEON

## 1. Descripción

Esta carpeta contiene la base de datos utilizada en el proyecto **"Exploración de la riqueza y distribución espacial de comunidades vegetales"**, desarrollado para el curso de Visualización y Análisis de Datos Medioambientales.

Los registros provienen del **National Ecological Observatory Network (NEON)**, una infraestructura de monitoreo ecológico de Estados Unidos que proporciona datos abiertos para investigación científica y educación.

La información permite explorar la composición florística, riqueza de especies, cobertura vegetal y distribución espacial de los registros de vegetación.

---

## 2. Archivos disponibles

| Archivo | Descripción |
|---|---|
| `plant_cover.csv` | Base de datos de vegetación con información taxonómica, geográfica, temporal y de cobertura vegetal. |

---

## 3. Características de la base de datos

La versión utilizada en este proyecto contiene:

- **293.078 registros** de vegetación.
- **7 variables** originales.
- **3.035 identificaciones taxonómicas distintas**.
- **39 sitios NEON** representados.

Estos valores corresponden a la versión analizada y pueden variar si se actualiza el archivo original.

---

## 4. Control de calidad

Se realizó una revisión preliminar de la estructura y consistencia de los datos mediante RStudio.

Los procedimientos incluyeron:

1. Identificación de valores faltantes (`NA`).
2. Comprobación de los tipos de datos de las variables.
3. Validación de rangos y valores esperados.
4. Revisión de la cobertura vegetal registrada.

### Resultados de la validación

| Variable | Valores faltantes | Fuera de rango | Estado |
|---|---:|---:|---|
| `species` | 0 | 0 | OK |
| `lat` | 0 | 0 | OK |
| `canopy_cover` | 814 | 0 | Revisar |

Se identificaron **814 registros sin información de cobertura vegetal**, equivalentes al **0,28 %** del total.

Para las tres variables incluidas en el diccionario de validación, no se detectaron observaciones fuera de las reglas de contenido establecidas.

---

## 5. Consideraciones metodológicas

- Los datos corresponden a información ecológica secundaria.
- Para calcular la riqueza se considera la combinación de `sitename` y `date` como unidad de observación.
- La riqueza corresponde al número de identificaciones taxonómicas distintas por unidad de observación.
- La frecuencia de registros no representa necesariamente abundancia de individuos.
- La cobertura vegetal se expresa como porcentaje y debe interpretarse considerando las características de cada unidad de muestreo.
- Los análisis son exploratorios y no establecen relaciones causales.

---

## 6. Fuente de los datos

**National Ecological Observatory Network (NEON)**

- **Sitio oficial:** https://www.neonscience.org/
- **Producto de datos:** [Plant presence and percent cover (DP1.10058.001)](https://data.neonscience.org/data-products/DP1.10058.001)

El archivo `plant_cover.csv` corresponde a una base de trabajo procesada a partir de registros NEON.

Los datos se utilizan con fines académicos para desarrollar análisis exploratorios y visualizaciones reproducibles en RStudio.
contenido directamente desde el repositorio. Sin embargo, el archivo se encuentra disponible para su descarga y posterior análisis en RStudio en formato csv.

---

### Fuente original

National Ecological Observatory Network (NEON).

https://www.neonscience.org/
