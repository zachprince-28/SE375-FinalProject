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
