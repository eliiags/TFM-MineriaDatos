/* Stand-in for the cross-validation results the %cruzadaSVMbin macro
   leaves in the dataset FINAL: 7 cross-validation error rates (media) per run. */
%macro mockfinal;
  %do n=1 %to 17;
    data final&n;
      do rep=1 to 7;
        media = 0.20 + mod(rep*5 + &n*3, 13)/150;
        output;
      end;
      drop rep;
    run;
    data final&n; set final&n; modelo=&n; run;
  %end;
%mend;
%mockfinal

data union_svm;
set final1 final2 final3 final4 final5 final6 
	final7 final8 final9 final10 final11 final12 
	final13 final14 final15 final16 final17; run;

ods html close; 
ods preferences;
ods graphics on / reset=all;
ods graphics off;
proc boxplot data=union_svm; 
	plot media*modelo;
	label modelo = 'Modelo';
	label media  = 'Tasa de fallos'; 
run;
