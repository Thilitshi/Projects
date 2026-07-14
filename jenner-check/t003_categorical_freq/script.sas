/*---------------------------------------------------------------
   2. COMPREHENSIVE DESCRIPTIVE ANALYSIS  (from Project221.sas)
   Categorical variable frequencies + hour distribution
----------------------------------------------------------------*/
data bike_data_prep;
    set mydata.group_9_train;
run;

/* Categorical variable frequencies */
proc freq data=bike_data_prep;
    tables Seasons Holiday Functioning_Day / nocum nopercent;
    title "Frequency Distributions - Categorical Variables";
run;

/* Hour distribution */
proc freq data=bike_data_prep;
    tables Hour / nocum nopercent;
    title "Frequency Distribution - Hour of Day";
run;
