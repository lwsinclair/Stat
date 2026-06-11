/* Source: 실험계획/실험 1 proc glm.sas
   One-way ANOVA and two-sample t-test comparing Ferrari vs Porsche highway MPG */

data mpg_highway;
input x $ mpg;
cards;
ferrari 21
ferrari 22
ferrari 22
ferrari 20
ferrari 22
ferrari 16
porsche 30
porsche 29
porsche 28
porsche 29
porsche 25
porsche 28
porsche 21
porsche 21
;
run;

proc glm data=mpg_highway;
class x;
model mpg=x;
run;

proc ttest data=mpg_highway;
class x;
var mpg;
run;
