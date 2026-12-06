# INTERACTION PLOTS 

# Rename columns to match your original ANOVA code
names(exp_df)[names(exp_df) == "Stop"] <- "stop"
names(exp_df)[names(exp_df) == "Tension"] <- "tension"
names(exp_df)[names(exp_df) == "Hook"] <- "hook"

# Check column names
names(exp_df)

mod <- aov(obs ~ stop * tension * hook, data = exp_df)
summary(mod)


par(mfrow = c(1, 3))

interaction.plot(
  exp_df$stop, exp_df$tension, exp_df$obs,
  type = "b",
  main = "Stop x Tension",
  xlab = "Stop Angle (Hole Number)",
  ylab = "Average Distance (inches)",
  trace.label = "Tension Pin"
)

interaction.plot(
  exp_df$stop, exp_df$hook, exp_df$obs,
  type = "b",
  main = "Stop x Hook",
  xlab = "Stop Angle (Hole Number)",
  ylab = "Average Distance (inches)",
  trace.label = "Hook Position"
)

interaction.plot(
  exp_df$tension, exp_df$hook, exp_df$obs,
  type = "b",
  main = "Tension x Hook",
  xlab = "Tension Pin (Hole Number)",
  ylab = "Average Distance (inches)",
  trace.label = "Hook Position"
)

par(mfrow = c(1, 1))

