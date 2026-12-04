
# Página web del proyecto NEON

## 1. Descripción

Esta carpeta contiene los archivos generados mediante **Quarto** para la publicación de la página web del proyecto **"Exploración de la riqueza y distribución espacial de comunidades vegetales"**.

La página integra los procedimientos metodológicos, resultados y visualizaciones desarrollados en RStudio a partir de registros ecológicos del **National Ecological Observatory Network (NEON)**.

Su propósito es comunicar los análisis de manera organizada, reproducible e interactiva.

---

## 2. Página web del proyecto

La versión publicada del informe se encuentra disponible en GitHub Pages:

**[Exploración de la riqueza y distribución espacial de comunidades vegetales](https://matt7uc.github.io/proyecto_final_comunidades_vegetales_neon/)**

La página permite consultar los objetivos, metodología, resultados y discusión del proyecto.

---

## 3. Organización del sitio web

El informe se estructura en cuatro secciones principales:

| Sección | Contenido |
|---|---|
| Introducción | Contextualización del estudio, objetivos y preguntas de investigación. |
| Metodología | Área de estudio, características de los datos, variables y control de calidad. |
| Resultados | Composición florística, riqueza de especies, cobertura vegetal y patrones espaciales. |
| Discusión | Interpretación de los resultados, limitaciones y principales hallazgos. |

---

## 4. Visualizaciones incorporadas

La página web presenta diferentes recursos para facilitar la exploración de los resultados.

### 4.1. Gráficos estadísticos

Se incorporaron visualizaciones elaboradas mediante `ggplot2`, incluyendo:

- Gráficos de barras para representar la frecuencia de especies.
- Diagramas de cajas para comparar la riqueza entre sitios NEON.
- Diagramas de cajas para evaluar la cobertura vegetal por especie.
- Gráficos de dispersión para explorar la asociación entre latitud y riqueza mediana.

### 4.2. Mapas interactivos

Se utilizaron mapas elaborados con el paquete `leaflet` para representar:

- La ubicación geográfica de los sitios NEON.
- La distribución espacial de la riqueza mediana de especies.
- Las diferencias de riqueza entre sitios de monitoreo.

Los mapas permiten navegar, cambiar la escala y consultar información descriptiva de los sitios.

### 4.3. Tablas de resultados

Se incorporaron tablas con información sobre:

- Características generales de la base de datos.
- Diccionario de variables.
- Control de calidad y validación.
- Frecuencia de especies.
- Riqueza observada por sitio.
- Estadísticas descriptivas de cobertura vegetal.
- Asociación entre latitud y riqueza de especies.

Algunas visualizaciones se organizan mediante pestañas para facilitar la navegación entre gráficos y tablas.

---

## 5. Archivos y funcionamiento

La página web se genera a partir de los archivos ubicados en la raíz del repositorio.

| Archivo | Función |
|---|---|
| [`index.qmd`](../index.qmd) | Documento principal que contiene el informe, los códigos y las visualizaciones. |
| [`_quarto.yml`](../_quarto.yml) | Configuración general del sitio web. |
| `index.html` | Página HTML generada mediante Quarto. |

Dependiendo de la configuración de Quarto, esta carpeta también puede contener archivos de estilos, imágenes y otros recursos necesarios para la visualización del sitio.

---

## 6. Actualización de la página web

Para actualizar los contenidos del sitio:

1. Modificar los scripts o archivos correspondientes en RStudio.
2. Ejecutar los análisis necesarios para actualizar tablas y figuras.
3. Abrir el documento `index.qmd`.
4. Guardar los cambios.
5. Ejecutar **Render** desde RStudio.
6. Revisar el documento HTML generado.
7. Realizar **Commit** y **Push** de los archivos actualizados hacia GitHub.

La publicación se realiza mediante **GitHub Pages**, utilizando los archivos HTML generados por Quarto.

**Nota:** No se recomienda editar manualmente `docs/index.html`, ya que su contenido se regenera desde `index.qmd`.

---

## 7. Herramientas utilizadas

| Herramienta | Aplicación |
|---|---|
| R | Procesamiento y análisis de datos. |
| RStudio | Desarrollo y ejecución de scripts. |
| Quarto | Elaboración del informe reproducible. |
| `ggplot2` | Gráficos estadísticos. |
| `leaflet` | Mapas interactivos. |
| Git | Control de versiones. |
| GitHub | Almacenamiento del repositorio. |
| GitHub Pages | Publicación de la página web. |

---

## 8. Fuente de información

Los datos utilizados proceden del **National Ecological Observatory Network (NEON)**.

- Sitio oficial: https://www.neonscience.org/
- Producto de datos: [Plant presence and percent cover (DP1.10058.001)](https://data.neonscience.org/data-products/DP1.10058.001)

La página fue desarrollada con fines académicos para el curso de Visualización y Análisis de Datos Medioambientales.

---

[Volver al README principal](../README.md)
