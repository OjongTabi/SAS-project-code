/* mock input standing in for work.clean_data (the repo's CSV is not shipped) */
data work.clean_data;
    input var1 var2;
    var1_var2 = var1 * var2;
    datalines;
1 10
2 12
3 .
4 9
5 15
6 11
7 14
8 8
;
run;

* Create a macro to automate repetitive tasks: generating summary statistics for a list of variables;
%macro summarise_vars(dataset, vars);
    %let var_count = %sysfunc(countw(&vars));

    %do i = 1 %to &var_count;
        %let var = %scan(&vars, &i);

        proc means data=&dataset mean median min max;
            var &var;
        run;
    %end;

%mend summarise_vars;

* Use the macro to generate summary statistics for var1, var2, and the interaction term;
%summarise_vars(work.clean_data, var1 var2 var1_var2);
