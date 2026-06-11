/* Source: 시계열/시계열2.sas
   AR(1) autoregressive model simulation and ARIMA identification */

data ar1;
x=0;
phi=0.5;
do t = 1 to 200;
  x = phi*x + rannor(20);
  output;
end;
run;

proc arima data = ar1;
identify var=x;
estimate p=1 plot;
forecast id = t lead = 5 out = res_ar1;
run;

proc print data=res_ar1 (obs=10);
run;
