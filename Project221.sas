"/home/u63794201/Group Data";

/*---------------------------------------------------------------
   COMPLETE METHODOLOGICAL ANALYSIS - Final Version
----------------------------------------------------------------*/

/*---------------------------------------------------------------
   1. DATA PREPARATION & CLEANING
----------------------------------------------------------------*/
ods rtf file="/home/u63792612/SAS Project/1_data_preparation.rtf";

/* Load and verify initial dataset */
data bike_data;
    set mydata.group_9_train;
run;

proc format;
    value TEMP 
        low - <3 = "COLD"
        3 - <20 = "MEDIUM"
        20 - high = "HOT";

    value DAYSTATE 
        0 - <6  = "MIDNIGHT"
        6 - <12 = "MORNING"
        12 - <18 = "AFTERNOON"
        18 - <24 = "EVENING";

    value MONTHSTATE 
        1 - <10 = "MONTHSTART"
        10 - <20 = "MIDMONTH"
        20 - high = "MONTHEND";

    value YEARSTATE 
        3 - 5 = "SPRING"
        6 - 8 = "SUMMER"
        9 - 11 = "AUTUMN"
        12, 1, 2 = "WINTER";
run;

proc contents data=bike_data;
    title "Initial Dataset Structure";
run;

/* Convert categorical variables to numeric codes */
data bike_data_prep;
    set bike_data;
    /* Holiday recode */
    if Holiday = "No Holiday" then Holiday = 0;
    else if Holiday = "Holiday" then Holiday = 1;

    /* Functioning Day recode */
    if Functioning_Day = "No" then Functioning_Day = 0;
    else if Functioning_Day = "Yes" then Functioning_Day = 1;

    /* Seasons recode */
    if Seasons = "Spring" then Seasons = 1;
    else if Seasons = "Summer" then Seasons = 2;
    else if Seasons = "Autumn" then Seasons = 3;
    else if Seasons = "Winter" then Seasons = 4;
run;

/* Verify binary outcome distribution */
proc freq data=bike_data_prep;
    tables Rented_Bike_Count / nocum;
    title "Binary Outcome Variable Distribution";
run;

proc contents data=bike_data_prep;
    title "Final Dataset Structure After Preparation";
run;

ods rtf close;

/*---------------------------------------------------------------
   2. COMPREHENSIVE DESCRIPTIVE ANALYSIS
----------------------------------------------------------------*/
ods rtf file="/home/u63792612/SAS Project/2_descriptive_analysis.rtf";

/* Continuous variable statistics */
proc means data=bike_data_prep n mean std min max skewness kurtosis;
    var Temperature Humidity Wind_speed Visibility Solar_Radiation Rainfall Snowfall;
    title "Descriptive Statistics - Continuous Variables";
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

/* COMPLETE HISTOGRAM ANALYSIS - All continuous variables */
proc sgplot data=bike_data_prep;
    histogram Temperature;
    density Temperature;
    title "Distribution of Temperature";
run;

proc sgplot data=bike_data_prep;
    histogram Humidity
