library(ggfourfold)
library(ggmosaic2)
library(ggplot2)
library(vcdExtra)
library(patchwork)
library(magick)

dpi <- 300

# logist_density for Titanicp data grouped by pclass
tp <- Titanicp |> tidyr::drop_na()

lgp <- logist_plot(
   survived ~ age, 
   data = tp, 
   group = "sex",
   marginal = "density",
   marginal.args = list(alpha = 0.35, linewidth = 0.6),
   group.colors = c("#7E3F8F", "#1B9E9E")  # Female = plum, Male = teal
) +
   labs(
      x = "Age", 
      y = "Pr(Survived)", 
      color = "Sex", 
      fill = "Sex"
   ) +  
   theme(
      text = element_text(size = 11),
      axis.text = element_text(size = rel(1)),
      legend.position = "none"
   )

# Mosaic of HEC data
hec_mos <- HairEyeColor |> 
   as.data.frame() |>
   ggplot(aes(x = product(Sex, Eye, Hair), weight = Freq)) +
   mosaic_settings(expected = "independence") +
   geom_mosaic() +
   scale_fill_residual(limits = c(-4, 4)) +
   theme_mosaic(rot_labels = 45) +
   theme(legend.position = "none")

# FF display of Berkley data (unstratified)
ff <- UCBAdmissions |>
   as.data.frame() |>
   ggplot(aes(x = Gender, y = Admit, weight = Freq)) +
   geom_fourfold(labels = "both") +
   # geom_fourfold draws labels at 5/6 of base_size on small panels,
   # so 11 * 6/5 gives 11 pt text to match the other panels
   theme_fourfold(base_size = 11 * 6/5)

# Combine via patchwork
title_pic <- lgp + hec_mos + ff

# Save image
ggsave("images/title-pic.png", title_pic, dpi = 300, width = 8, height = 4, units = "in")

image_read("images/title-pic.png") |>
   image_trim() |>
   image_border("white", "20x20") |>
   image_write("images/title-pic.png")
