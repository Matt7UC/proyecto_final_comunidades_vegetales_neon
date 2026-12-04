# ============================================================
# PROYECTO: ANALISIS DE COMUNIDADES VEGETALES NEON
# Autor: Matias Rojas
# ============================================================

# Objetivo:
# Comparar los valores de cobertura vegetal de las diez
# especies con mayor frecuencia de registros en NEON.
#
# Se calcularan estadisticos descriptivos y se elaborara
# un diagrama de cajas (boxplot).


# ------------------------------------------------------------
# 1. CARGAR LIBRERIAS
# ------------------------------------------------------------

library(readr)
library(dplyr)
library(ggplot2)


# ------------------------------------------------------------
# 2. IMPORTAR DATOS
# ------------------------------------------------------------

# Reutilizar el script de importacion del repositorio
source("script/01_importar_datos.R")

# Comprobar dimensiones
dim(datos_plant_cover)

# Verificar variables necesarias
stopifnot(
  all(c("species", "canopy_cover") %in%
        names(datos_plant_cover))
)

# Comprobar que cobertura sea numerica
stopifnot(is.numeric(datos_plant_cover$canopy_cover))


# ------------------------------------------------------------
# 3. IDENTIFICAR LAS 10 ESPECIES MAS FRECUENTES
# ------------------------------------------------------------

especies_top10 <- datos_plant_cover %>%
  filter(
    !is.na(species),
    trimws(species) != ""
  ) %>%
  count(
    species,
    name = "n_registros",
    sort = TRUE
  ) %>%
  slice_head(n = 10)

# Mostrar tabla
print(especies_top10)


# ------------------------------------------------------------
# 4. PREPARAR Y VALIDAR COBERTURA VEGETAL
# ------------------------------------------------------------

# Seleccionar las 10 especies mas frecuentes
datos_top10 <- datos_plant_cover %>%
  semi_join(
    especies_top10,
    by = "species"
  )

# Identificar cobertura valida
datos_top10 <- datos_top10 %>%
  mutate(
    cobertura_valida =
      is.finite(canopy_cover) &
      between(canopy_cover, 0, 100)
  )

# Revisar valores validos e invalidos
control_cobertura <- datos_top10 %>%
  group_by(species) %>%
  summarise(
    n_total = n(),
    n_validos = sum(cobertura_valida),
    n_faltantes = sum(is.na(canopy_cover)),
    n_fuera_rango = sum(
      !is.na(canopy_cover) &
        (
          !is.finite(canopy_cover) |
            canopy_cover < 0 |
            canopy_cover > 100
        )
    ),
    .groups = "drop"
  )

print(control_cobertura)

# Mantener solamente valores de cobertura validos
datos_cobertura <- datos_top10 %>%
  filter(cobertura_valida)

if (nrow(datos_cobertura) == 0) {
  stop("No existen registros validos de cobertura.")
}


# ------------------------------------------------------------
# 5. CALCULAR ESTADISTICOS DESCRIPTIVOS
# ------------------------------------------------------------

resumen_cobertura <- datos_cobertura %>%
  group_by(species) %>%
  summarise(
    n_validos = n(),
    
    media = mean(canopy_cover),
    
    mediana = median(canopy_cover),
    
    Q1 = unname(
      quantile(canopy_cover, 0.25)
    ),
    
    Q3 = unname(
      quantile(canopy_cover, 0.75)
    ),
    
    RIC = IQR(canopy_cover),
    
    minimo = min(canopy_cover),
    
    maximo = max(canopy_cover),
    
    .groups = "drop"
  ) %>%
  left_join(
    especies_top10,
    by = "species"
  ) %>%
  arrange(desc(mediana))

# Mostrar resultados
print(resumen_cobertura)


# ------------------------------------------------------------
# 6. GRAFICO DE COBERTURA POR ESPECIE
# ------------------------------------------------------------

grafico_cobertura <- ggplot(
  datos_cobertura,
  aes(
    x = reorder(
      species,
      canopy_cover,
      FUN = median
    ),
    y = canopy_cover
  )
) +
  
  geom_boxplot(
    fill = "#78A990",
    color = "#24513C",
    outlier.alpha = 0.25,
    linewidth = 0.5
  ) +
  
  coord_flip() +
  
  labs(
    title = "Variacion de la cobertura vegetal",
    
    subtitle = paste(
      "Diez especies con mayor frecuencia",
      "de registros en NEON"
    ),
    
    x = "Especies vegetales",
    
    y = "Cobertura vegetal (%)",
    
    caption = paste(
      "Fuente: Elaboracion propia",
      "a partir de datos NEON"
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
    
    axis.text.y = element_text(
      face = "italic",
      size = 10
    ),
    
    panel.grid.minor = element_blank()
  )

# Mostrar grafico
print(grafico_cobertura)


# ------------------------------------------------------------
# 7. EXPORTAR RESULTADOS
# ------------------------------------------------------------

# Crear carpetas si no existen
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

# Exportar tabla
write_csv(
  resumen_cobertura,
  "resultados/08_resumen_cobertura_especies.csv"
)

# Exportar control de calidad
write_csv(
  control_cobertura,
  "resultados/08_validacion_cobertura.csv"
)

# Exportar figura
ggsave(
  filename = "figuras/08_cobertura_por_especie.png",
  plot = grafico_cobertura,
  width = 12,
  height = 7,
  dpi = 300,
  bg = "white"
)

# Confirmar finalizacion
cat("Script 08 ejecutado correctamente.\n")
