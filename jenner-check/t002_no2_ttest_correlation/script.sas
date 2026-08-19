* -----------------------------------------------------------------------
  Adapted from STAT6250-01_w17-team-1_project2_data_analysis_by_MG.sas
  (team-1_project2, "The PROCrastinators").

  The original script %includes a sibling data-preparation file that
  fetches five raw workbooks over the wire via PROC HTTP from filebin.ca
  (URLs now dead) before running its own analysis. For this bundle the
  fetch + import section of that data-preparation file is replaced with
  small inline DATALINES blocks carrying the same column names/types as
  the team's committed data/*.xls and data/*.csv files (UN city population
  figures, EEA German NO2/O3 station statistics, US EPA pollution
  monitoring). Every downstream PROC SORT / PROC MEANS / merge step, and
  every statement below the original @setup/%include boundary — including
  the PROC CORR, PROC TTEST, and PROC MEANS calls — is unchanged from the
  author's own code.
  ----------------------------------------------------------------------- ;

* -----------------------------------------------------------------------
  Jenner compatibility bundle — mock data substitution.
  The original STAT6250-01_w17-team-1_project2_data_preparation.sas fetches
  five raw workbooks over the wire via PROC HTTP (filebin.ca URLs, now dead)
  and PROC IMPORT (dbms=xls). This header stands those five datasets up
  in-place from small inline DATALINES blocks that match the real column
  names and types (confirmed against the team's committed data/*.xls and
  data/*.csv files), so every PROC SORT / PROC MEANS / DATA-step merge step
  below runs completely unmodified from the original.
  ----------------------------------------------------------------------- ;

* us12pop_raw — mirrors data/2012_US_population.csv (UN city population data);
data us12pop_raw;
	length country_or_area $ 32 city $ 25 state $ 20 city_type $ 20
		record_type $ 24 reliability $ 24 value_footnotes $ 8;
	infile datalines dsd dlm='|' missover;
	input country_or_area $ year area $ sex $ city $ state $ city_type $
		record_type $ reliability $ source_year value value_footnotes $;
	datalines;
United States of America|2012|Total|Both Sexes|Abilene|Texas|City proper|Estimate - de jure|Final figure, complete|2014|118887|1,2
United States of America|2012|Total|Both Sexes|Akron|Ohio|City proper|Estimate - de jure|Final figure, complete|2014|198549|1,2
United States of America|2012|Total|Both Sexes|Albuquerque|New Mexico|City proper|Estimate - de jure|Final figure, complete|2014|555417|1,2
United States of America|2012|Total|Both Sexes|Anchorage|Alaska|City proper|Estimate - de jure|Final figure, complete|2014|298610|1,2
United States of America|2012|Total|Both Sexes|Phoenix|Arizona|City proper|Estimate - de jure|Final figure, complete|2014|1488750|1,2
United States of America|2012|Total|Both Sexes|Tucson|Arizona|City proper|Estimate - de jure|Final figure, complete|2014|524295|1,2
United States of America|2012|Total|Both Sexes|Burbank|California|City proper|Estimate - de jure|Final figure, complete|2014|104709|1,2
United States of America|2012|Total|Both Sexes|Costa Mesa|California|City proper|Estimate - de jure|Final figure, complete|2014|111918|1,2
United States of America|2012|Total|Both Sexes|Des Moines|Iowa|City proper|Estimate - de jure|Final figure, complete|2014|206688|1,2
United States of America|2012|Total|Both Sexes|Wilmington|Delaware|City proper|Estimate - de jure|Final figure, complete|2014|71292|1,2
United States of America|2012|Total|Both Sexes|Atlanta|Georgia|City proper|Estimate - de jure|Final figure, complete|2014|447841|1,2
United States of America|2012|Total|Both Sexes|Chicago|Illinois|City proper|Estimate - de jure|Final figure, complete|2014|2718782|1,2
United States of America|2012|Total|Both Sexes|Denver|Colorado|City proper|Estimate - de jure|Final figure, complete|2014|649654|1,2
United States of America|2012|Total|Both Sexes|Portland|Oregon|City proper|Estimate - de jure|Final figure, complete|2014|609456|1,2
United States of America|2012|Total|Both Sexes|Austin|Texas|City proper|Estimate - de jure|Final figure, complete|2014|885400|1,2
;
run;

* ger12pop_raw — mirrors data/2012_Germany_population.xls;
data ger12pop_raw;
	length country_or_area $ 32 city $ 26 city_type $ 20
		record_type $ 24 reliability $ 24 value_footnotes $ 8;
	infile datalines dsd dlm='|' missover;
	input country_or_area $ year area $ sex $ city $ city_type $
		record_type $ reliability $ source_year value value_footnotes $;
	datalines;
Germany|2012|Total|Both Sexes|Aachen|City proper|Estimate - de jure|Final figure, complete|2012|260454|
Germany|2012|Total|Both Sexes|Augsburg|City proper|Estimate - de jure|Final figure, complete|2012|266647|
Germany|2012|Total|Both Sexes|Bergisch Gladbach|City proper|Estimate - de jure|Final figure, complete|2012|105836|
Germany|2012|Total|Both Sexes|Berlin|City proper|Estimate - de jure|Final figure, complete|2012|3501872|
Germany|2012|Total|Both Sexes|Bonn|City proper|Estimate - de jure|Final figure, complete|2012|318809|
Germany|2012|Total|Both Sexes|Frankfurt (Oder)|City proper|Estimate - de jure|Final figure, complete|2012|63076|
Germany|2012|Total|Both Sexes|Potsdam|City proper|Estimate - de jure|Final figure, complete|2012|157579|
Germany|2012|Total|Both Sexes|Brandenburg an der Havel|City proper|Estimate - de jure|Final figure, complete|2012|71742|
Germany|2012|Total|Both Sexes|Hamburg|City proper|Estimate - de jure|Final figure, complete|2012|1734272|
Germany|2012|Total|Both Sexes|Munich|City proper|Estimate - de jure|Final figure, complete|2012|1388308|
Germany|2012|Total|Both Sexes|Cologne|City proper|Estimate - de jure|Final figure, complete|2012|1024373|
Germany|2012|Total|Both Sexes|Dresden|City proper|Estimate - de jure|Final figure, complete|2012|526953|
Germany|2012|Total|Both Sexes|Leipzig|City proper|Estimate - de jure|Final figure, complete|2012|531562|
Germany|2012|Total|Both Sexes|Dortmund|City proper|Estimate - de jure|Final figure, complete|2012|573639|
Germany|2012|Total|Both Sexes|Essen|City proper|Estimate - de jure|Final figure, complete|2012|574635|
;
run;

* us12pol_raw — mirrors data/2012_US_pollution.xls (Kaggle US pollution monitoring);
data us12pol_raw;
	length address $ 40 country $ 32 state $ 20 city $ 26
		NO2_Units $ 20 O3_Units $ 20 SO2_Units $ 20 CO_Units $ 20;
	infile datalines dsd dlm='|' missover;
	input observation county_code site_num address $ country $ state $ city $
		date_local NO2_Units $ NO2_Mean O3_Units $ O3_Mean
		SO2_Units $ SO2_Mean CO_Units $ CO_Mean;
	format date_local date9.;
	datalines;
0|4|13|1645 E ROOSEVELT ST|United States of America|Texas|Abilene|20909|Parts per billion|9.42|Parts per million|0.031|Parts per billion|0.90|Parts per million|0.210
1|4|13|1645 E ROOSEVELT ST|United States of America|Texas|Abilene|20910|Parts per billion|10.10|Parts per million|0.029|Parts per billion|0.85|Parts per million|0.198
2|39|60|300 WHITTLESEY AVE|United States of America|Ohio|Akron|20909|Parts per billion|14.55|Parts per million|0.026|Parts per billion|1.20|Parts per million|0.340
3|39|60|300 WHITTLESEY AVE|United States of America|Ohio|Akron|20910|Parts per billion|15.02|Parts per million|0.024|Parts per billion|1.15|Parts per million|0.352
4|1|23|500 CENTRAL AVE|United States of America|New Mexico|Albuquerque|20909|Parts per billion|8.10|Parts per million|0.033|Parts per billion|0.55|Parts per million|0.150
5|2|10|4TH AVE STATION|United States of America|Alaska|Anchorage|20909|Parts per billion|12.30|Parts per million|0.021|Parts per billion|1.05|Parts per million|0.410
6|4|13|1645 E ROOSEVELT ST|United States of America|Arizona|Phoenix|20909|Parts per billion|21.21|Parts per million|0.015|Parts per billion|1.46|Parts per million|1.183
7|4|13|1645 E ROOSEVELT ST|United States of America|Arizona|Phoenix|20910|Parts per billion|20.98|Parts per million|0.016|Parts per billion|1.40|Parts per million|1.150
8|4|19|22ND ST MONITOR|United States of America|Arizona|Tucson|20909|Parts per billion|6.85|Parts per million|0.037|Parts per billion|0.40|Parts per million|0.110
9|4|19|22ND ST MONITOR|United States of America|Arizona|Tucson|20910|Parts per billion|7.02|Parts per million|0.036|Parts per billion|0.38|Parts per million|0.105
10|6|20|MAGNOLIA AVE|United States of America|California|Burbank|20909|Parts per billion|18.44|Parts per million|0.019|Parts per billion|1.90|Parts per million|2.410
11|6|21|NEWPORT BLVD|United States of America|California|Costa Mesa|20909|Parts per billion|9.90|Parts per million|0.030|Parts per billion|0.62|Parts per million|0.090
12|77|10|GRAND AVE|United States of America|Iowa|Des Moines|20909|Parts per billion|11.15|Parts per million|0.027|Parts per billion|0.05|Parts per million|0.230
13|10|3|MARKET ST|United States of America|Delaware|Wilmington|20909|Parts per billion|13.70|Parts per million|0.023|Parts per billion|2.85|Parts per million|0.520
20|3|30|MONROEVILLE BLVD|United States of America|Pennsylvania|Municipality of Monroeville|20909|Parts per billion|11.90|Parts per million|0.026|Parts per billion|0.72|Parts per million|0.260
14|89|5|PEACHTREE ST|United States of America|Georgia|Atlanta|20909|Parts per billion|16.80|Parts per million|0.022|Parts per billion|1.35|Parts per million|0.610
15|31|1|MICHIGAN AVE|United States of America|Illinois|Chicago|20909|Parts per billion|19.50|Parts per million|0.018|Parts per billion|1.70|Parts per million|0.780
16|1|1|COLFAX AVE|United States of America|Colorado|Denver|20909|Parts per billion|13.20|Parts per million|0.025|Parts per billion|0.95|Parts per million|0.330
17|51|2|BURNSIDE ST|United States of America|Oregon|Portland|20909|Parts per billion|10.75|Parts per million|0.028|Parts per billion|0.70|Parts per million|0.245
18|453|8|CONGRESS AVE|United States of America|Texas|Austin|20909|Parts per billion|12.90|Parts per million|0.024|Parts per billion|0.88|Parts per million|0.290
;
run;

* ger12pol_NO_raw — mirrors NO2_station_statistics tab of data/2012_Germany_pol_NO.xls;
data ger12pol_NO_raw;
	length country_iso_code $ 12 city_name $ 25 station_european_code $ 12
		type_of_station $ 20 station_type_of_area $ 20 component_caption $ 8;
	infile datalines dsd dlm='|' missover;
	input country_iso_code $ city_name $ station_european_code $ type_of_station $
		station_type_of_area $ component_caption $ statistics_year statistic_value;
	datalines;
Germany|Aachen|DENW094|Background|urban|NO2|2012|22.40
Germany|Augsburg|DEBY038|Background|urban|NO2|2012|19.80
Germany|Bergisch Gladbach|DENW182|Background|suburban|NO2|2012|15.60
Germany|Berlin|DEBE010|Traffic|urban|NO2|2012|41.20
Germany|Bonn|DENW068|Background|urban|NO2|2012|24.90
Germany|Frankfurt (Oder)|DEBB042|Background|suburban|NO2|2012|14.13
Germany|Frankfurt (Oder)|DEBB045|Traffic|urban|NO2|2012|33.37
Germany|Potsdam|DEBB021|Background|urban|NO2|2012|18.65
Germany|Brandenburg an der Havel|DEBB055|Background|suburban|NO2|2012|17.20
Germany|Hamburg|DEHH008|Traffic|urban|NO2|2012|45.60
Germany|Munich|DEBY007|Traffic|urban|NO2|2012|48.30
Germany|Cologne|DENW059|Background|urban|NO2|2012|29.80
Germany|Dresden|DESN004|Background|urban|NO2|2012|26.10
Germany|Dortmund|DENW063|Background|urban|NO2|2012|23.75
Germany|Essen|DENW075|Background|urban|NO2|2012|27.40
;
run;

* ger12pol_O_raw — mirrors O3_station_statistics tab of data/2012_Germany_pol_O.xls;
data ger12pol_O_raw;
	length country_iso_code $ 12 city_name $ 25 station_european_code $ 12
		type_of_station $ 20 station_type_of_area $ 20 component_caption $ 8;
	infile datalines dsd dlm='|' missover;
	input country_iso_code $ city_name $ station_european_code $ type_of_station $
		station_type_of_area $ component_caption $ statistics_year statistic_value;
	datalines;
Germany|Aachen|DENW094|Background|urban|O3|2012|98.40
Germany|Augsburg|DEBY038|Background|urban|O3|2012|102.30
Germany|Bergisch Gladbach|DENW182|Background|suburban|O3|2012|105.10
Germany|Berlin|DEBE010|Traffic|urban|O3|2012|88.60
Germany|Bonn|DENW068|Background|urban|O3|2012|96.20
Germany|Frankfurt (Oder)|DEBB042|Background|suburban|O3|2012|105.79
Germany|Potsdam|DEBB021|Background|urban|O3|2012|109.06
Germany|Brandenburg an der Havel|DEBB055|Background|suburban|O3|2012|109.38
Germany|Hamburg|DEHH008|Traffic|urban|O3|2012|85.40
Germany|Munich|DEBY007|Traffic|urban|O3|2012|82.90
Germany|Cologne|DENW059|Background|urban|O3|2012|100.50
Germany|Dresden|DESN004|Background|urban|O3|2012|103.70
Germany|Dortmund|DENW063|Background|urban|O3|2012|97.80
Germany|Essen|DENW075|Background|urban|O3|2012|99.20
;
run;

* sort and check raw datasets for duplicates with respect to their unique ids, 
removing blank rows, if needed;
proc sort
		nodupkey
		data=us12pop_raw
		dupout=us12pop_dup
		out=us12pop_sorted;
	by
		city
		state;
run;

proc sort
		nodupkey
		data=ger12pop_raw
		dupout=ger12pop_dup
		out=ger12pop_sorted;
	by
		city;
run;

proc sort
		nodupkey
		data=us12pol_raw
		dupout=us12pol_dup
		out=us12pol_sorted;
	by
		observation;
run;

proc sort
		nodupkey
		data=ger12pol_NO_raw
		dupout=ger12pol_NO_dup
		out=ger12pol_NO_sorted;
	by
		station_european_code;
run;

proc sort
		nodupkey
		data=ger12pol_O_raw
		dupout=ger12pol_O_dup
		out=ger12pol_O_sorted;
	by
		station_european_code;
run;

*Create dataset of US average NO2, O3, SO2, & CO levels by city. Each city can 
have more than one observation ID (unique ID) associated to it. In order to 
merge with the US population dataset, we must take the average emissions values 
for each city so that one observation in this dataset corresponds to only one US 
city. The new unique key will be city name.;
proc sort data=us12pol_raw;
	by city state country;
run;

*Create new dataset which contains NO2, O3, SO2, & CO means by city. Means will 
be grouped by city, state, and country because two or more cities may have the 
same name, but located in different states.;
proc means data=us12pol_raw mean nonobs nway noprint;
	class city state country;
	var NO2_Mean O3_Mean SO2_Mean CO_Mean;
	OUTPUT OUT=us12pol_avg;
run;

data us12pol (keep=city country NO2_Mean O3_Mean SO2_Mean CO_Mean);
	set us12pol_avg;
	by city;
	if _STAT_="MEAN" and city^="";
	format NO2_Mean 7.2;
	format O3_Mean 7.2;
	format SO2_Mean 7.2;
	format CO_Mean 7.2;
	O3_Mean=O3_Mean*1000; /*Convert to same scale (ppb) for analysis*/
	CO_Mean=CO_Mean*1000; /*Convert to same scale (ppb) for analysis*/
run;

*Create dataset of Germany's average NO2 levels by city. Each city can have more 
than one station (unique ID) that monitors NO2 emissions. In order to merge with 
the German population dataset, we must take the average NO2 values for each city 
so that one observation in this dataset corresponds to only one German city. The 
new unique key will be city name.;
proc sort data=ger12pol_NO_sorted;
	by city_name;
run;

*Create new dataset which contains the average NO2 levels by city;
proc means data=ger12pol_NO_sorted mean nonobs nway noprint;
	class city_name country_iso_code;
	var statistic_value;
	OUTPUT OUT = ger12pol_NO_avg;
run;

data ger12pol_NO (keep=city country NO2_Mean);
	set ger12pol_NO_avg;
	by city_name;
	if _STAT_="MEAN" and city_name^="";
	format statistic_value 7.2;
	rename statistic_value=NO2_Mean;
	rename city_name=City;
	rename country_iso_code=Country;
run;

*Create dataset of Germany's average O3 levels by city. Each city can have more 
than one station (unique ID) that monitors O3 emissions. In order to merge with 
the German population dataset, we must take the average O3 values for each city 
so that one observation in this dataset corresponds to only one German city. The 
new composite key will be city name.;
proc sort data=ger12pol_O_sorted;
	by city_name;
run;

*Create new dataset which contains the average O3 levels by city;
proc means data=ger12pol_O_sorted mean nonobs nway noprint;
	class city_name country_iso_code;
	var statistic_value;
	OUTPUT OUT = ger12pol_O_avg;
run;

data ger12pol_O (keep=city country O3_Mean);
	set ger12pol_O_avg;
	by city_name;
	if _STAT_="MEAN" and city_name^="";
	format statistic_value 7.2;
	rename statistic_value=O3_Mean;
	rename city_name=City;
	rename country_iso_code=Country;
run;

*Merge vertically US and German population data sets;
data us_ger_pop (drop=year area sex city_type record_type reliability 
	source_year value_footnotes state);
	format country_or_area $ 24. city $25.;
	set 
		ger12pop_sorted 
		us12pop_sorted;
	rename value=population;
	rename country_or_area=country;
run;

*Merge horizontally US and German pollution datasets;
data us_ger_pol;
	merge 
		us12pol
		ger12pol_no
		ger12pol_o;
	by city;
run;

*Merge US & Germany population and US & Germany pollution datasets;
proc sort data=us_ger_pop;
	by city;
run;

data us_ger_main;
	merge
		us_ger_pop
		us_ger_pol;
	by city;
run;

*Remove any cities that do not have pollution data. This will be the primary 
data set used in answering research questions.;
data us_ger_data;
	set us_ger_main;
	where NO2_mean>=-10 or CO_mean>=-10 or SO2_mean>=-10 or O3_mean>=-10;
run;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;

title1"What is the correlation of NO2 to population in the US versus Germany?"
;

title2"Rationale: The purpose of this analysis is try to identify the relationship of population to average NO2 levels in cities between the two countries."
;

footnote1"There was little correlation/relationship between the population and NO2 levels for either country."
;

footnote2"Using a significance value of .05, Germany's correlation p-value was .24 and the US's correlation p-vaue was .16. Bothe were higher than the designated significance value. We can conclude there is little correlation between population and average NO2 values for cities in both countries."
;

footnote3"Future analysis could include identifying correlations for SO2, O3, and CO to population. This will help to identify which emission type(s) is influenced by population the most and identify reasons for the correlation."
;

*
Note: This calculates the correlation coefficients of using each country's 
respective population and average NO2 by city. The correlation coefficients of 
each country will be compared to see the relationship of NO2 to population for 
each country.

Methodology: Correlation analysis using PROC CORR was performed for each country 
to analyze the relationship of population to NO2.;

title3"US: Population to NO2 Correlation";

proc corr data=us_ger_data;
	var population NO2_mean;
	where country="United States of America";
run;

title3"Germany: Population to NO2 Correlation";

proc corr data=us_ger_data;
	var population NO2_mean;
	where country="Germany";
run;

title;
footnote;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;

title1"Is the difference in average NO2 levels between cities in the United States and Germany significant?"
;

title2"Rationale: The purpose of this question is to identify if the difference in average city NO2 levels between the two countries are actually meaningful and better understand the difference between the two means."
;

title3 "If it is significantly different, additional analysis can be conducted to better understand how their respective country is handling NO2 emissions."
;

footnote1"The two sample t-test resulted in P values less than .001 (lower than the significance value of .05). This can be interpreted as cities in the United States having a statistically significant lower NO2 levels compared to cities in Germany."
;

footnote2"The distribution of NO2 means in Germany was normally distributed versus U.S. not being normally distribution "
;

footnote3"These resuts were surprising. Germany is known to have more stringent emissions requirements than the US. Further analysis is needed to identify if their regulations focuses on a specific type of emissions like CO2 vs NO2."
;

*
Note: The two sample t-test will identify the significance of the NO2 mean 
difference between the countries and its significance level.

Methodology: PROC TTEST was used to perform the two sample t-test.;

proc ttest data=us_ger_data cochran;
	class country;
	var NO2_mean;
run;

title;
footnote;

*******************************************************************************;
* Research Question Analysis Starting Point;
*******************************************************************************;

title1"What are the average NO2 and O3 levels for the US and Germany?"
;

title2"Rationale: The purpose of this question is to better understand pollution levels in 2012 between the two countries."
;

footnote1"Cities in Germany on average had higher average NO2 (34) and O3 (106) levels than the United States (NO2: 11 O3: 27)."
;

footnote2"Future analysis could include collecting more data from the United States and to perform a two sample t-test for O3."
;

*
Note: The mean for NO2 and O3 will be calculated for each country using PROC 
Means.

Methodology: PROC MEANS was used to identify the average NO2 and O3 levels for 
both countries.;

proc means data=us_ger_data nonobs;
	class country;
	var NO2_Mean O3_mean;
run;

title;
footnote;