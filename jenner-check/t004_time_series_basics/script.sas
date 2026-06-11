/* Source: 시계열/시계열1.sas
   Time series basics: inline data input, date generation, and white noise simulation */

/* 1.1 Data input with time index */
data sample;
	input t A;
	cards;
1 2
2 11
3 12
4 29
5 6
6 10
7 23
8 33
9 13
10 46
;
run;

proc print data=sample;
run;

/* 1.2 Generate time variable automatically */
data sample_2;
set sample;
drop t;
run;

data sample_2;
set sample_2;
t+1;
run;

/* White noise stationary time series */
data wn;
do t=1 to 200;
  x=rannor(10000);
  output;
end;
run;

proc print data=wn (obs=10);
run;
