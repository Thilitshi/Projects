/*---------------------------------------------------------------
   2. COMPREHENSIVE DESCRIPTIVE ANALYSIS  (from Project221.sas)
   Continuous variable statistics.

   The external mydata.group_9_train libname is inlined here as a
   Seoul-bike mock of the same schema, so this script runs on its
   own (e.g. POSTed straight to /v1/quick).
----------------------------------------------------------------*/
data bike_data_prep;
    length Seasons $6 Holiday $10 Functioning_Day $3;
    infile datalines dsd dlm='|';
    input Hour Rented_Bike_Count Temperature Humidity Wind_speed
          Visibility Solar_Radiation Rainfall Snowfall
          Seasons $ Holiday $ Functioning_Day $;
    datalines;
0|254|-5.2|37|2.2|2000|0.0|0.0|0.0|Winter|No Holiday|Yes
1|204|-5.5|38|0.8|2000|0.0|0.0|0.0|Winter|No Holiday|Yes
2|173|-6.0|39|1.0|2000|0.0|0.0|0.0|Winter|No Holiday|Yes
3|107|-6.2|40|0.9|2000|0.0|0.0|0.0|Winter|No Holiday|Yes
6|181|-3.5|27|4.0|1928|0.01|0.0|0.0|Spring|No Holiday|Yes
7|460|12.3|45|1.2|1500|0.2|0.0|0.0|Spring|No Holiday|Yes
8|930|15.1|40|1.8|1400|0.5|0.0|0.0|Spring|No Holiday|Yes
9|490|18.7|35|2.0|1600|1.1|0.0|0.0|Summer|Holiday|Yes
11|502|25.0|28|3.0|1800|2.0|0.0|0.0|Summer|Holiday|Yes
13|700|28.8|24|3.1|1950|2.1|0.0|0.0|Summer|No Holiday|Yes
14|745|29.5|23|2.8|1980|1.8|0.0|0.0|Summer|No Holiday|Yes
16|905|24.1|33|2.0|1900|0.6|0.0|0.0|Autumn|No Holiday|Yes
17|1100|20.5|41|1.6|1850|0.1|0.5|0.0|Autumn|No Holiday|Yes
18|1350|16.2|55|1.2|1700|0.0|1.2|0.0|Autumn|No Holiday|No
19|1200|12.8|62|1.0|1600|0.0|0.8|0.0|Winter|No Holiday|No
20|980|8.4|70|0.9|1400|0.0|0.3|0.5|Winter|No Holiday|Yes
21|760|4.1|74|1.1|1200|0.0|0.0|1.2|Winter|No Holiday|Yes
23|390|-2.3|52|1.8|1800|0.0|0.0|0.0|Winter|No Holiday|Yes
;
run;

/* Continuous variable statistics */
proc means data=bike_data_prep n mean std min max skewness kurtosis;
    var Temperature Humidity Wind_speed Visibility Solar_Radiation Rainfall Snowfall;
    title "Descriptive Statistics - Continuous Variables";
run;
