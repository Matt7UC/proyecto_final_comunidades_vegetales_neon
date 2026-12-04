# ============================================================
# PROYECTO: ANALISIS DE COMUNIDADES VEGETALES NEON
# Autor: Matias Rojas
# ============================================================

# Objetivo:
# Explorar la relacion entre la latitud geografica
# y la riqueza mediana de especies vegetales
# entre sitios de monitoreo NEON.
#
# Pregunta de investigacion:
# Se identifican patrones espaciales en la variacion
# de la riqueza de especies entre sitios NEON?


# ------------------------------------------------------------
# 1. CARGAR LIBRERIAS
# ------------------------------------------------------------

library(readr)
library(dplyr)
library(ggplot2)


# ------------------------------------------------------------
# 2. IMPORTAR BASE DE DATOS
# ------------------------------------------------------------

# Utilizar el script de importacion existente
source("script/01_importar_datos.R")

# Comprobar dimensiones
dim(datos_plant_cover)

# Verificar variables necesarias
variables_09 <- c(
  "species", "sitename", "date", "lat", "lon"
)

if (!all(variables_09 %in% names(datos_plant_cover))) {
  stop("Faltan variables necesarias para el analisis.")
}

if (!is.numeric(datos_plant_cover$lat) ||
    !is.numeric(datos_plant_cover$lon)) {
  stop("Las coordenadas deben ser numericas.")
}


# ------------------------------------------------------------
# 3. PREPARAR Y VALIDAR REGISTROS ESPACIALES
# ------------------------------------------------------------

datos_espaciales_09 <- datos_plant_cover %>%
  filter(
    !is.na(species),
    trimws(species) != "",
    !is.na(sitename),
    trimws(sitename) != "",
    !is.na(date),
    is.finite(lat),
    is.finite(lon),
    between(lat, -90, 90),
    between(lon, -180, 180)
  ) %>%
  mutate(
    sitio_neon = sub("_.*$", "", sitename)
  )

# Revisar registros disponibles
cat(
  "Registros validos para el analisis:",
  nrow(datos_espaciales_09), "\n"
)


# ------------------------------------------------------------
# 4. CALCULAR RIQUEZA POR UNIDAD DE MUESTREO
# ------------------------------------------------------------

# Mantener el criterio utilizado en el script 04

riqueza_unidades_09 <- datos_espaciales_09 %>%
  group_by(
    sitio_neon,
    sitename,
    date
  ) %>%
  summarise(
    riqueza = n_distinct(species),
    lat = median(lat),
    lon = median(lon),
    .groups = "drop"
  )

# Revisar primeros registros
head(riqueza_unidades_09)


# ------------------------------------------------------------
# 5. RESUMIR RIQUEZA Y LATITUD POR SITIO NEON
# ------------------------------------------------------------

riqueza_latitud_09 <- riqueza_unidades_09 %>%
  group_by(sitio_neon) %>%
  summarise(
    n_unidades_fecha = n(),
    
    n_unidades = n_distinct(sitename),
    
    riqueza_mediana = median(riqueza),
    
    riqueza_minima = min(riqueza),
    
    riqueza_maxima = max(riqueza),
    
    latitud = median(lat),
    
    longitud = median(lon),
    
    .groups = "drop"
  ) %>%
  arrange(latitud)

# Mostrar resultados
print(riqueza_latitud_09)

cat(
  "Numero de sitios NEON:",
  nrow(riqueza_latitud_09), "\n"
)


# ------------------------------------------------------------
# 6. EVALUAR ASOCIACION LATITUD - RIQUEZA
# ------------------------------------------------------------

# Comprobar que existan sitios suficientes
if (
  nrow(riqueza_latitud_09) < 3 ||
  n_distinct(riqueza_latitud_09$latitud) < 2 ||
  n_distinct(riqueza_latitud_09$riqueza_mediana) < 2
) {
  stop("No existen suficientes datos variables para evaluar la asociacion.")
}

# Correlacion de Spearman
correlacion_09 <- cor.test(
  riqueza_latitud_09$latitud,
  riqueza_latitud_09$riqueza_mediana,
  method = "spearman",
  exact = FALSE
)

# Extraer coeficiente
rho_spearman_09 <- unname(
  correlacion_09$estimate
)

# Modelo lineal exploratorio
modelo_latitud_09 <- lm(
  riqueza_mediana ~ latitud,
  data = riqueza_latitud_09
)

# Resumen del modelo
print(summary(modelo_latitud_09))

# Tabla resumen de la asociacion
resumen_asociacion_09 <- tibble::tibble(
  n_sitios = nrow(riqueza_latitud_09),
  
  rho_spearman = round(
    rho_spearman_09, 3
  ),
  
  pendiente_lineal = round(
    unname(coef(modelo_latitud_09)["latitud"]),
    3
  ),
  
  R2_lineal = round(
    summary(modelo_latitud_09)$r.squared,
    3
  )
)

print(resumen_asociacion_09)


# ------------------------------------------------------------
# 7. GRAFICO: LATITUD VS RIQUEZA MEDIANA
# ------------------------------------------------------------

grafico_patrones_09 <- ggplot(
  riqueza_latitud_09,
  aes(
    x = latitud,
    y = riqueza_mediana
  )
) +
  
  # Tendencia lineal exploratoria
  geom_smooth(
    method = "lm",
    formula = y ~ x,
    se = TRUE,
    color = "#B36B46",
    fill = "#B36B46",
    alpha = 0.15,
    linewidth = 1
  ) +
  
  # Representar sitios NEON
  geom_point(
    aes(size = n_unidades_fecha),
    shape = 21,
    fill = "#39805E",
    color = "white",
    stroke = 0.7,
    alpha = 0.9
  ) +
  
  # Identificar sitios
  geom_text(
    aes(label = sitio_neon),
    size = 3,
    vjust = -0.8,
    check_overlap = TRUE
  ) +
  
  # Tamaño segun registros unidad-fecha
  scale_size_continuous(
    range = c(3, 9),
    name = "Unidades-fecha"
  ) +
  
  # Dejar espacio para etiquetas
  scale_y_continuous(
    expand = expansion(
      mult = c(0.05, 0.15)
    )
  ) +
  
  labs(
    title = "Patrones espaciales de riqueza vegetal",
    
    subtitle = paste0(
      "Relacion entre latitud y riqueza mediana",
      " | Spearman rho = ",
      round(rho_spearman_09, 2)
    ),
    
    x = "Latitud geografica (grados)",
    
    y = "Riqueza mediana de especies",
    
    caption = paste(
      "Cada punto representa un sitio NEON.",
      "Fuente: Elaboracion propia a partir de datos NEON."
    )
  ) +
  
  theme_minimal(base_size = 12) +
  
  theme(
    plot.title = element_text(
      face = "bold",
      size = 15
    ),
    
    plot.subtitle = element_text(
      size = 11
    ),
    
    panel.grid.minor = element_blank(),
    
    legend.position = "right"
  )

# Mostrar grafico
print(grafico_patrones_09)


# ------------------------------------------------------------
# 8. EXPORTAR RESULTADOS
# ------------------------------------------------------------

dir.create(
  "resultados",
  showWarnings = FALSE,
  recursive = TRUE
)

dir.create(
  "figuras",
  showWarnings = FALSE,
  recursive = TRUE
)

# Tabla de riqueza y latitud por sitio
write_csv(
  riqueza_latitud_09,
  "resultados/09_riqueza_latitud_sitios.csv"
)

# Tabla de correlacion y ajuste lineal
write_csv(
  resumen_asociacion_09,
  "resultados/09_resumen_asociacion_latitud.csv"
)

# Exportar grafico
ggsave(
  filename = "figuras/09_patrones_latitud_riqueza.png",
  plot = grafico_patrones_09,
  width = 11,
  height = 7,
  dpi = 300,
  bg = "white"
)