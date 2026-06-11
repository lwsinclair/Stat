/* Source: 실험계획/실험14 ANCOVA.sas
   Analysis of Covariance (ANCOVA): sheep weight gain study
   with pre-experiment weight as covariate */

data sheep;
input AB $ x y;
cards;
a1b1 209.3 11.2
a1b1 286.9 27.2
a1b1 259.1 24.4
a1b1 273.2 24
a2b1 252.4 26.1
a2b1 302.1 30.6
a2b1 287.5 31
a2b1 276.3 24.4
;
run;

/* Correlation: pre-weight vs weight gain */
proc corr data=sheep;
var x y;
run;

/* Test interaction between treatment and covariate */
proc glm data=sheep;
class AB;
model y= AB x AB*x;
run;

/* ANCOVA: treatment effect controlling for pre-weight */
proc glm data=sheep;
class AB;
model y=AB x;
run;
