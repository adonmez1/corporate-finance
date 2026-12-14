/* cap input rows for the captured run */
options obs=100;
/* sample gvkey-date returns standing in for the author's my.temp */
libname my '.';
data my.temp;
  length gvkey $6;
  format current_date lag_date date9.;
  do gvkey='001000','002000';
    do i=0 to 11;
      current_date='02mar2020'd+i;
      lag_date=current_date-3;
      daily_ret=(mod(i*7+length(strip(gvkey)),11)-5)/200;
      dummy=(i in (4,8,11));
      output;
    end;
  end;
  drop i;
run;
