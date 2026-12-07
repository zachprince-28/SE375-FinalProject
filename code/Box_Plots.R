#BOXPLOT 

library(ggplot2)

# Create a combination label for each experimental run
exp_df$Combination <- interaction(
  exp_df$stop,
  exp_df$tension,
  exp_df$hook,
  sep = "-"
)

# Create box plot
ggplot(exp_df, aes(x = Combination, y = obs)) +
  geom_boxplot(fill = "steelblue", color = "black") +
  labs(
    title = "Launch Distance by Factor Combination",
    x = "Stop - Tension - Hook (Hole Numbers)",
    y = "Launch Distance (inches)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    axis.text.x = element_text(angle = 45, hjust = 1)
  )
