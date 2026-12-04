
# Figuras y visualizaciones de comunidades vegetales NEON

## 1. Descripción

Esta carpeta contiene las figuras generadas durante el desarrollo del proyecto **"Exploración de la riqueza y distribución espacial de comunidades vegetales"**, correspondiente al curso de Visualización y Análisis de Datos Medioambientales.

Las visualizaciones fueron elaboradas mediante RStudio, utilizando principalmente el paquete `ggplot2`, a partir de registros ecológicos del **National Ecological Observatory Network (NEON)**.

Su propósito es facilitar la interpretación de los patrones de composición florística, riqueza de especies, cobertura vegetal y distribución espacial de los sitios de monitoreo.

---

## 2. Figuras generadas

| Archivo | Script de origen | Descripción |
|---|---|---|
| `02_mapa_riqueza_neon.png` | `04_mapa_riqueza.R` | Distribución geográfica de la riqueza mediana por sitio NEON. |
| `08_cobertura_por_especie.png` | `08_cobertura_por_especie.R` | Comparación de la cobertura vegetal entre las diez especies más frecuentes. |
| `09_patrones_latitud_riqueza.png` | `09_patrones_espaciales_riqueza.R` | Relación entre latitud geográfica y riqueza mediana de especies. |

Las figuras se exportaron en formato PNG para facilitar su visualización e incorporación en documentos y presentaciones.

Los nombres incluidos corresponden a los archivos definidos en los scripts desarrollados. Otras figuras del repositorio pueden incorporarse a este inventario.

---

## 3. Distribución espacial de la riqueza vegetal

**Archivo:** `02_mapa_riqueza_neon.png`

**Script:** `04_mapa_riqueza.R`

Esta figura representa la distribución geográfica de los sitios de monitoreo NEON considerados en el proyecto.

Para su elaboración se calculó la riqueza de especies por combinación de unidad de muestreo y fecha, obteniendo posteriormente la riqueza mediana por sitio.

### Elementos representados

- **Ubicación de los puntos:** coordenadas geográficas de los sitios NEON.
- **Color:** riqueza mediana de especies.
- **Tamaño:** número de combinaciones unidad-fecha evaluadas.
- **Mapa base:** representación de los límites geográficos.

La figura permite identificar diferencias espaciales en la riqueza observada y comparar visualmente los sitios de monitoreo.

### Visualización

![Distribución espacial de la riqueza vegetal](02_mapa_riqueza_neon.png)

---

## 4. Variación de la cobertura vegetal por especie

**Archivo:** `08_cobertura_por_especie.png`

**Script:** `08_cobertura_por_especie.R`

Esta figura presenta diagramas de cajas (*boxplots*) para las diez especies vegetales con mayor frecuencia de registros en la base NEON.

El análisis considera únicamente valores de cobertura válidos, comprendidos entre 0 y 100 %.

### Elementos representados

- **Eje X:** especies vegetales.
- **Eje Y:** porcentaje de cobertura registrada.
- **Línea central de cada caja:** mediana de cobertura.
- **Límites de las cajas:** primer y tercer cuartil (Q1 y Q3).
- **Bigotes:** valores comprendidos dentro de los límites convencionales de 1,5 veces el rango intercuartílico.
- **Puntos exteriores:** observaciones estadísticamente atípicas.

La figura permite comparar la tendencia central y variabilidad de la cobertura vegetal entre las especies seleccionadas.

Los valores atípicos no representan necesariamente errores de medición, por lo que se conservaron cuando cumplían las reglas de validación.

### Visualización

![Variación de la cobertura vegetal por especie](08_cobertura_por_especie.png)

---

## 5. Patrones espaciales de riqueza vegetal

**Archivo:** `09_patrones_latitud_riqueza.png`

**Script:** `09_patrones_espaciales_riqueza.R`

Esta figura representa la relación exploratoria entre la latitud geográfica y la riqueza mediana de especies de los sitios de monitoreo NEON.

El análisis considera cada sitio como una observación y utiliza una correlación de Spearman y un ajuste lineal descriptivo.

### Elementos representados

- **Eje X:** latitud geográfica.
- **Eje Y:** riqueza mediana de especies.
- **Puntos:** sitios de monitoreo NEON.
- **Tamaño de los puntos:** número de combinaciones unidad-fecha evaluadas.
- **Círculos y cuadrados:** grupos de riqueza definidos según la mediana de los sitios.
- **Línea de tendencia:** ajuste lineal exploratorio.
- **Banda alrededor de la línea:** intervalo de confianza del ajuste lineal.

En la versión analizada se obtuvo una correlación de Spearman de **ρ = -0,08**, correspondiente a una asociación monotónica negativa muy débil entre latitud y riqueza mediana.

Este resultado no permite establecer relaciones causales entre la ubicación geográfica y la diversidad vegetal.

### Visualización

![Relación entre latitud y riqueza mediana](09_patrones_latitud_riqueza.png)

---

## 6. Mapas interactivos

Además de las figuras estáticas, el proyecto incorpora mapas interactivos elaborados mediante el paquete `leaflet`.

Estos permiten:

- Navegar por la distribución geográfica de los sitios NEON.
- Acercar y alejar el mapa.
- Consultar información descriptiva de cada sitio.
- Visualizar diferencias en la riqueza mediana.
- Alternar entre mapas de calles y vistas satelitales.

Los mapas interactivos se integran directamente en la página Quarto del proyecto.

A diferencia de las figuras PNG, estos mapas se presentan como componentes HTML y no necesariamente como imágenes almacenadas en esta carpeta.

**Página web del proyecto:**

https://matt7uc.github.io/proyecto_final_comunidades_vegetales_neon/

---

## 7. Reproducibilidad de las figuras

Las figuras fueron elaboradas mediante scripts de R disponibles en la carpeta [`script/`](../script/).

Para regenerar una visualización, se debe ejecutar el script correspondiente desde el directorio principal del proyecto.

Por ejemplo:

**Mapa de riqueza vegetal:**

`script/04_mapa_riqueza.R`

**Cobertura vegetal por especie:**

`script/08_cobertura_por_especie.R`

**Patrones espaciales de riqueza:**

`script/09_patrones_espaciales_riqueza.R`

Las figuras exportadas se almacenan en esta carpeta y pueden actualizarse al ejecutar nuevamente los scripts.

---

## 8. Consideraciones para la interpretación

Las visualizaciones corresponden a análisis exploratorios de registros ecológicos secundarios.

Su interpretación debe considerar:

- Diferencias en el esfuerzo de muestreo entre sitios.
- Variaciones en las fechas de observación.
- Diferencias entre frecuencia de registros, riqueza y cobertura vegetal.
- Posibles diferencias ambientales entre las localidades.
- Limitaciones para establecer relaciones causales a partir de análisis descriptivos.

Las figuras tienen como finalidad comunicar los patrones observados y facilitar la exploración de las comunidades vegetales analizadas.

---

## 9. Fuente de información

**National Ecological Observatory Network (NEON)**

Producto: *Plant presence and percent cover (DP1.10058.001)*.

https://data.neonscience.org/data-products/DP1.10058.001

**Elaboración:** figuras desarrolladas mediante RStudio a partir de datos NEON.

---

[Volver al README principal](../README.md)
