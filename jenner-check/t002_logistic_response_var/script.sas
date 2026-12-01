/* mock input standing in for work.clean_data (the repo's CSV is not shipped) */
data work.clean_data;
    length var1 $12;
    infile datalines dlm='|';
    input var1 $ var2 response_var;
    var1_var2 = (var1 = 'old category') * var2;
    datalines;
new category|10|0
new category|12|0
new category|9|1
new category|15|1
new category|11|0
new category|14|1
new category|8|0
new category|13|1
old category|10|1
old category|12|1
old category|9|0
old category|15|1
old category|11|0
old category|14|1
old category|8|0
old category|7|0
;
run;

* Perform logistic regression;
proc logistic data=work.clean_data descending;
    class var1(param=ref ref='new category');
    model response_var(event='1') = var1 var2 var1_var2;
run;
