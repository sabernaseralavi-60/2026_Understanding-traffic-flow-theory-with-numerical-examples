# Shared visual identity for every figure in the book.
# source("R/theme_traffic.R") at the top of a chapter's setup chunk.

suppressPackageStartupMessages(library(ggplot2))

traffic_palette <- c(
  asphalt       = "#23262B",
  teal          = "#0E7C86",
  amber         = "#F2A900",
  safety_orange = "#E8543D",
  slate         = "#5C6670",
  fog           = "#B9C0C6"
)

traffic_bg <- "#FBFAF7"
traffic_grid <- "#E4E1DA"

#' A clean, editorial ggplot2 theme used throughout the book
theme_traffic <- function(base_size = 12, base_family = "") {
  theme_minimal(base_size = base_size, base_family = base_family) +
    theme(
      plot.title = element_text(face = "bold", size = rel(1.2),
                                 color = traffic_palette[["asphalt"]],
                                 hjust = 0, margin = margin(b = 6)),
      plot.subtitle = element_text(color = traffic_palette[["slate"]],
                                    margin = margin(b = 10)),
      plot.caption = element_text(color = traffic_palette[["slate"]],
                                   size = rel(0.75), hjust = 1,
                                   margin = margin(t = 8)),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(color = traffic_grid, linewidth = 0.3),
      axis.title = element_text(color = traffic_palette[["asphalt"]]),
      axis.text = element_text(color = traffic_palette[["slate"]]),
      legend.position = "bottom",
      legend.title = element_text(face = "bold", color = traffic_palette[["asphalt"]]),
      legend.text = element_text(color = traffic_palette[["slate"]]),
      strip.text = element_text(face = "bold", color = "white", margin = margin(4, 4, 4, 4)),
      strip.background = element_rect(fill = traffic_palette[["asphalt"]], color = NA),
      plot.background = element_rect(fill = traffic_bg, color = NA),
      panel.background = element_rect(fill = traffic_bg, color = NA),
      plot.title.position = "plot"
    )
}

traffic_scale <- unname(traffic_palette[c("teal", "amber", "safety_orange", "slate", "asphalt", "fog")])

scale_color_traffic_d <- function(...) ggplot2::scale_color_manual(values = traffic_scale, ...)
scale_fill_traffic_d  <- function(...) ggplot2::scale_fill_manual(values = traffic_scale, ...)

scale_color_traffic_c <- function(...) {
  ggplot2::scale_color_gradient(low = traffic_palette[["amber"]],
                                 high = traffic_palette[["teal"]], ...)
}
scale_fill_traffic_c <- function(...) {
  ggplot2::scale_fill_gradient(low = traffic_palette[["amber"]],
                                high = traffic_palette[["teal"]], ...)
}

theme_set(theme_traffic())
