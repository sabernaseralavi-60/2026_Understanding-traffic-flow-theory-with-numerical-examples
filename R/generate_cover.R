# Generates images/cover.png and images/favicon.png used by _quarto.yml.
# Run once from the project root: Rscript R/generate_cover.R
# The art is a stylised time-space (trajectory) diagram: a platoon of
# vehicles cruises freely, meets a braking wave, and the shockwave
# propagates backward through the stream -- the visual idea that opens
# Chapter 7. Built entirely with ggplot2, no external images.

suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
})

source("R/theme_traffic.R")

set.seed(42)

simulate_trajectory <- function(id, t0, v_free = 28, v_jam = 4,
                                 brake_t = 55, brake_x = 780,
                                 recover_t = 95) {
  t <- seq(t0, 160, by = 0.5)
  x <- numeric(length(t))
  x[1] <- 0
  v <- v_free
  for (i in seq_along(t)[-1]) {
    dt <- t[i] - t[i - 1]
    dist_to_wave <- brake_x - x[i - 1]
    slowing <- t[i] > brake_t & t[i] < recover_t & dist_to_wave < 260
    speeding_up <- t[i] >= recover_t
    if (slowing) {
      v <- max(v_jam, v - dt * 1.6)
    } else if (speeding_up) {
      v <- min(v_free, v + dt * 0.9)
    } else {
      v <- min(v_free, v + dt * 0.4)
    }
    x[i] <- x[i - 1] + v * dt
  }
  tibble(id = id, t = t, x = x)
}

traj <- bind_rows(lapply(1:26, function(i) simulate_trajectory(i, t0 = (i - 1) * 3.4)))
traj <- traj |> filter(x <= 1400, x >= 0)

pal <- c("#F2A900", "#0E7C86", "#E8543D", "#B9C0C6")
traj <- traj |> mutate(col = pal[(id %% length(pal)) + 1])

p <- ggplot(traj, aes(t, x, group = id, color = col)) +
  geom_line(linewidth = 0.55, alpha = 0.92, lineend = "round") +
  scale_color_identity() +
  scale_x_continuous(expand = expansion(mult = c(0.02, 0.02))) +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.02))) +
  theme_void() +
  theme(
    plot.background = element_rect(fill = "#1B1D21", color = NA),
    panel.background = element_rect(fill = "#1B1D21", color = NA),
    plot.margin = margin(0, 0, 0, 0)
  )

ggsave("images/cover.png", p, width = 8, height = 12, dpi = 220, bg = "#1B1D21")

p_fav <- ggplot(traj |> filter(t < 70), aes(t, x, group = id, color = col)) +
  geom_line(linewidth = 1.1, lineend = "round") +
  scale_color_identity() +
  theme_void() +
  theme(
    plot.background = element_rect(fill = "#1B1D21", color = NA),
    panel.background = element_rect(fill = "#1B1D21", color = NA),
    plot.margin = margin(2, 2, 2, 2)
  )
ggsave("images/favicon.png", p_fav, width = 2, height = 2, dpi = 96, bg = "#1B1D21")

cat("Cover and favicon written to images/\n")
