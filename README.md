# SE375 Project: Red Group
This SE375 project focuses on applying statistical methods and experimental design to evaluate the performance of a Statapult. The Statapult is a mechanical launching device with several adjustable settings that influence the distance and accuracy of a projectile. Understanding how these settings interact is essential to achieving consistent results to hit a specified target. By applying statistical methods and experimental design, our team will develop a better understanding of the Statapult’s performance and its ability to consistently reach a specified target distance of 85 inches.

########################################################################################
# Table of Contents
1. #### Problem Definition ❓
2. #### Project Goal 🏆 
3. #### Design 🖥️
4. #### Data Inspection 🔎
5. #### ANOVA
6. #### ANOVA Analysis 
7. #### Regression 📈
8. #### Assumptions Check ✔️
9. #### Conclusion and Recommendation 🎊
\
\
########################################################################################
# Problem Definition
The purpose of this experiment is to determine which statapult settings have the greatest effect on launch distance. These factors include the type of ball launched with it (dimpled, smooth, hallow), hook position, stop angle, arm angle, and tension pin. Our goal distance was an 85 inch target, and the experimental design we chose was full factorial. We chose this becasue we are shooting for a specific distance. The full factorial design allows us to gather more data, as well as more specific data on each of the factors we want to test. 


##### Table 1. Factors and Low/High Settings 📊

|            | Low  | High |
|:-----------|:-----:|:----:|
| **Stop**       | 4     | 3    |
| **Tension**    | 2     | 1    |
| **Hook**       | 4      | 1   |

*Table 1 above represents the factors and their associated low and high settings on the statapult.*

\
\
########################################################################################
# Project Goal 🏆
The goal of this project is to identify a combination of Statapult settings that consistently launches a projectile 85 inches. Our team aims to determine which factors have statistically significant effects on launch distance. Using the results we gather, our team will provide a recommendation to the analyst on how to configure the Statapult to hit the specified target consistently. 
\
\
########################################################################################
# Design
Our team conducted a full factorial experimental design to evaluate the effects of three factors at two different levels.
- Experimental design: Full Factorial 
  - Three independent factors 
  - Two levels per factor
  - Eight combinations
  - Four observations per combination
  - 32 total observations
-  Response Variable:
  - Launch distance (inches)
- Independant Variables
  - Stop position
  - Tension pin position
  - Hook position

The full factorial design allowed our team to evaluate the main effects of each factor, as well as the two-way and three-way interactions between factors. 
\
\
#####################################################################################
# Data Inspection 🔎:
Before conducting statistical analysis, our team visually inspected the data using boxplots to evaluate the distribution, variability, and consistency of launch distances across each treatment combination.

![Boxplot of Treatments](output/BoxPlot.png)

The box plot depicts the launch distances by treatment combination. The horizontal line within each box represents the median launch distance, while the box represents the middle 50% of observations.

  
The boxplots show noticeable differences in launch distance across the eight treatment combinations. The combination of Stop 3, Tension 1, and Hook 1 produced the greatest launch distances, while the combination of Stop 4, Tension 2, and Hook 3 produced the shortest launch distances. Although none of the tested combinations consistently achieved the 85-inch target, the 4-2-3 combination produced results closest to the desired distance.
\
\
#####################################################################################
# ANOVA
The purpose of the Analysis of Variance (ANOVA) is to determine which factors and interactions have a statistically significant effect on launch distance. Our team conducted a three-factor ANOVA using a significance level of 0.05, corresponding to a 95% confidence level.
\
\
#####################################################################################
# ANOVA Analysis
The ANOVA results indicate that all three main factors, stop position, tension pin position, and hook position, have a statistically significant effect on launch distance. Stop position had the greatest effect, with an F-value of 45.408, followed by tension pin position and hook position.

![ANOVA Results](output/Anova_output.png)

The interaction between stop position and tension pin position was statistically significant, with a p-value of 0.017. This indicates that the effect of adjusting the stop position on launch distance is dependent on the tension pin setting.

The remaining two-way interactions and the three-way interaction had p-values greater than 0.05. Therefore, our team failed to reject their respective null hypotheses.

\
\
#####################################################################################
# Regression 📈
Based on the ANOVA results, our team determined that all three main factors and the interaction between stop position and tension pin position should be considered when developing a reduced regression model.

![Main Effects](output/Main_Effects_output.png)

The main effects plot visually represents the relationship between each factor level and average launch distance. All three factors demonstrate a negative slope when transitioning from their high setting to their low setting. Stop position produced the greatest change in average launch distance, decreasing the distance by approximately 22 inches. 

These findings support the ANOVA results, which identified stop position as the most influential factor. Since our target distance is 85 inches, adjusting the factors toward their low settings provides the greatest chance of our team hitting the specified target

![Interactions](output/Interactions_plots_output.png)

The interaction plots were used to visually evaluate how the relationship between one factor and launch distance changes depending on the setting of another factor.

The stop position and tension pin interaction plot demonstrates noticeably nonparallel lines. This indicates that changing the stop position has a greater effect on launch distance when the tension pin is set to position 1 than when it is set to position 2.
\
\
#####################################################################################
# Assumptions Check ✔️
To evaluate the validity of our statistical analysis, our team inspected the residual plots to determine whether the assumptions associated with the model were reasonably satisfied.

![Residual Diagnostics](output/Regression_output.png)

Residuals vs. Fitted: The residuals appear to be distributed around zero without a clear systematic pattern, supporting the appropriateness of the fitted model.

Q-Q Residuals: The residuals generally follow the reference line, suggesting that the normality assumption is reasonably satisfied.

Scale-Location: The plot does not demonstrate a clear increasing or decreasing trend in residual variability, providing preliminary support for the constant variance assumption.

Residuals vs. Factor Levels: The residuals do not demonstrate an obvious systematic pattern across the treatment combinations. However, observations 14 and 21 appear to have relatively large negative residuals and should be investigated.

\
\
#####################################################################################
# Conclusion and Recommendation 🎊
By using a full factorial experimental design, ANOVA, and graphical analysis, our team identified the factors that have the greatest effect on Statapult launch distance. Stop position was determined to be the most influential factor, followed by tension pin position and hook position. Additionally, the interaction between stop position and tension pin position was found to be statistically significant.

The treatment combination we were going to use produced a median launch distance of approximately 99 inches, making it the closest tested combination to the specified 85-inch target. However, our team was unable to consistently achieve the desired launch distance using the settings.
- Stop Position: 4
- Tension Pin: 2
- Hook Position: 3

Using these results, our team decided to use the following configuration to hit the specified target:
- Stop Position: 4
- Tension Pin: 3
- Hook Position: 4

This combination allowed our team to successfully hit the 85-inch target consistently on launch day. Our team decided to use these settings because higher hole numbers (low factor settings) generally produced shorter average distances, so we adjusted the configuration toward higher hole numbers.


