/* Source: 실험계획/실험 6 모형진단.sas
   Model diagnostics: residual normality test using PROC UNIVARIATE
   Cigarette tar content one-way ANOVA with residual analysis */

data cigarette;
input company $ tar @@;
cards;
carlton 0.16
carlton 0.14
carlton 0.21
carlton 0.14
carlton 0.13
now 0.19
now 0.20
now 0.23
now 0.18
now 0.19
cambridge 0.21
cambridge 0.17
cambridge 0.19
cambridge 0.23
cambridge 0.20
;
run;

/* One-way ANOVA with residuals */
proc glm data=cigarette;
class company;
model tar=company;
output out=resid r=res;
run;

/* Normality test on residuals */
proc univariate data=resid normal;
var res;
run;

/* Homogeneity of variance: Bartlett test */
proc glm data=cigarette;
class company;
model tar = company;
means company / hovtest=bartlett;
run;
