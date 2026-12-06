library(ggplot2)
set.seed(42)

#--set up randomized experiment

#factors and levels
# positions 4 (low) and 3 (high) on Statapult
stop <- c('high:3','low:4') 
# positions 2 (low) and 1 (high) on Statapult
tension <- c('high:1','low:2') 
# positions hole 1 (high), hole 3(low) 
hook <- c('high:1','low:3') 

#generate combinations
combinations <- expand.grid(stop, tension, hook)

#duplicate for 3 replicates
exp_df <- rbind(combinations, combinations, combinations, combinations)

#look at data 
head(exp_df)

#quick summary
summary(exp_df)

#rename columns, randomize, add run column
colnames(exp_df) <- c('stop','tension','hook')
exp_df <- exp_df[sample(1:nrow(exp_df), size = nrow(exp_df), replace = FALSE),]
exp_df$run <- 1:nrow(exp_df)

#--do experiment
#keep in mind the DOE principles of randomization, replication, and blocking

#look at the experiment types 
View(exp_df)

#fill in obs as you go
### Only use ONE of these, they are from different classes ###
exp_df$obs <- c(103,119,115,138,120,139,132,153,95,126,108,130,108,108,162,160,93,114,114,129,96,143,152,151,103,123,116,135,115,128,132,158)
exp_df$obs <- c()
exp_df$obs <- c()


#REGRESSION PLOTS 
library(ggplot2)

# Make sure factors are categorical
exp_df$stop <- as.factor(exp_df$stop)
exp_df$tension <- as.factor(exp_df$tension)
exp_df$hook <- as.factor(exp_df$hook)

# Full factorial model
mod <- aov(obs ~ stop * tension * hook, data = exp_df)

# Display all four diagnostic plots
par(mfrow = c(2, 2))
plot(mod)
par(mfrow = c(1, 1))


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



# INTERACTION PLOTS 

# Rename columns to match your original ANOVA code
names(exp_df)[names(exp_df) == "Stop"] <- "stop"
names(exp_df)[names(exp_df) == "Tension"] <- "tension"
names(exp_df)[names(exp_df) == "Hook"] <- "hook"

# Check column names
names(exp_df)

#ANOVA 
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
