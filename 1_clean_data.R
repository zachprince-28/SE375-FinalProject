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

#--analyze
mod <- aov(obs ~ stop + tension + hook, data = exp_df)
summary(mod)
#this is a two way interaction effect test, to make it more 
#interaction multiply by whatever you need
mod <- aov(obs ~ stop + tension + +hook + stop*tension*hook, data = exp_df)
summary(mod)
