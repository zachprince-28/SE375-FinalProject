# MAIN EFFECTS PLOT (slide 7)
library(ggplot2)

# Enter the actual experimental data in run order
exp_df <- data.frame(
  Hook = rep(c(3, 1), 16),
  Stop = rep(c(4, 4, 3, 3, 4, 4, 3, 3), 4),
  Tension = rep(c(2, 2, 2, 2, 1, 1, 1, 1), 4),
  obs = c(
    103, 119, 115, 138, 120, 139, 132, 153,
    95, 126, 108, 130, 108, 108, 162, 160,
    93, 114, 114, 129, 96, 143, 152, 151,
    103, 123, 116, 135, 115, 128, 132, 158
  )
)

# Assign Low and High levels
exp_df$Hook_Position <- factor(
  ifelse(exp_df$Hook == 3, "Low", "High"),
  levels = c("Low", "High")
)

exp_df$Stop_Position <- factor(
  ifelse(exp_df$Stop == 4, "Low", "High"),
  levels = c("Low", "High")
)

exp_df$Tension_Pin <- factor(
  ifelse(exp_df$Tension == 2, "Low", "High"),
  levels = c("Low", "High")
)

# Calculate average distance for each factor level
main_effects <- rbind(
  data.frame(
    Factor = "Stop Position",
    Setting = levels(exp_df$Stop_Position),
    Average_Distance = as.numeric(
      tapply(exp_df$obs, exp_df$Stop_Position, mean)
    )
  ),
  data.frame(
    Factor = "Tension Pin",
    Setting = levels(exp_df$Tension_Pin),
    Average_Distance = as.numeric(
      tapply(exp_df$obs, exp_df$Tension_Pin, mean)
    )
  ),
  data.frame(
    Factor = "Hook Position",
    Setting = levels(exp_df$Hook_Position),
    Average_Distance = as.numeric(
      tapply(exp_df$obs, exp_df$Hook_Position, mean)
    )
  )
)

main_effects$Factor <- factor(
  main_effects$Factor,
  levels = c("Stop Position", "Tension Pin", "Hook Position")
)

# Create main effects plot
ggplot(main_effects,
       aes(x = Setting, y = Average_Distance, group = 1)) +
  geom_line(color = "steelblue", linewidth = 1.2) +
  geom_point(color = "steelblue", size = 3) +
  facet_wrap(~Factor) +
  labs(
    title = "Main Effects Plot",
    x = "Factor Level",
    y = "Average Launch Distance (inches)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    strip.text = element_text(face = "bold")
  )


