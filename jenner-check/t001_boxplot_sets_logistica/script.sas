/* Stand-in for the cross-validation results the %cruzadalogistica macro
   leaves in the dataset FINAL: 8 cross-validation error rates (media) per set. */
%macro mockfinal(n, base);
  data finalset&n;
    do rep=1 to 8;
      media = &base + mod(rep*7 + &n*3, 11)/200;
      output;
    end;
    drop rep;
  run;
%mend;
%mockfinal(1, 0.30)
%mockfinal(2, 0.27)
%mockfinal(3, 0.25)
%mockfinal(5, 0.24)
%mockfinal(8, 0.23)
%mockfinal(9, 0.235)
%mockfinal(10, 0.22)
%mockfinal(11, 0.225)

data finalset1;  set finalset1;  modelo=1;  run;
data finalset2;  set finalset2;  modelo=2;  run;
data finalset3;  set finalset3;  modelo=3;  run;
data finalset5;  set finalset5;  modelo=5;  run;
data finalset8;  set finalset8;  modelo=8;  run;
data finalset9;  set finalset9;  modelo=9;  run;
data finalset10; set finalset10; modelo=10; run;
data finalset11; set finalset11; modelo=11; run;

/* Mostramos el gráfico */
ods html close; 
ods preferences;
ods graphics on / reset=all;
ods graphics off;
data unionsets; set finalset1 finalset2 finalset3 /*finalset4*/ finalset5 /*finalset6 finalset7*/ finalset8 finalset9 finalset10 finalset11;
proc boxplot data=unionsets; 
	plot media*modelo;
	label modelo = 'Sets';
	label media  = 'Tasa de fallos'; 
run;
