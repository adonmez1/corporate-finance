/* cap input rows for the captured run */
options obs=100;
/* sample daily security rows standing in for comp.secd, plus the libnames the script uses */
libname comp '.';
libname my '.';
data comp.secd;
  length gvkey $6 iid $3 tpci $1 curcdd fic $3;
  format datadate date9.;
  do gvkey='001000','002000';
    iid='01'; tpci='0'; curcdd='USD'; fic='USA';
    ajexdi=1; cshoc=1000000;
    do i=0 to 29;
      datadate='02mar2020'd+i;
      prccd=20+mod(i*7,5)+(gvkey='002000')*10;
      cshtrd=1000+i*10;
      trfd=.; adrrc=.;
      if i=10 then trfd=1.01;
      output;
    end;
  end;
  drop i;
run;
