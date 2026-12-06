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
8. #### Regression Analysis 📈
9. #### Assumptions Check ✔️
10. #### Conclusion and Recommendation 🎊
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
In this section, I want to present the boxplot visualization that I have in my output folder which is a result of the R script.
\
#![Boxplots of treatments](output/treatment_boxplot.png "Boxplot of Treatments")
*Figure 1 depicts the shot distances by treatment combination. The average of each combination is represented by the line in the center of the box. There are outliers in two of the combinations. 

\
\
#####################################################################################
# ANOVA
The purpose of ANOVA is to... 
