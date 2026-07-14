/*---------------------------------------------------------------
   2. COMPREHENSIVE DESCRIPTIVE ANALYSIS  (from Project221.sas)
   Histogram + density of continuous variables
----------------------------------------------------------------*/
data bike_data_prep;
    set mydata.group_9_train;
run;

/* COMPLETE HISTOGRAM ANALYSIS - continuous variables */
proc sgplot data=bike_data_prep;
    histogram Temperature;
    density Temperature;
    title "Distribution of Temperature";
run;

proc sgplot data=bike_data_prep;
    histogram Humidity;
    density Humidity;
    title "Distribution of Humidity";
run;
