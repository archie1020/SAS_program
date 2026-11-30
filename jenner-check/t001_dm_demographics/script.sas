/*Process the raw demographic data from a CSV file*/
%common;

proc format;
   value trt
      1 = "Active"
      0 = "Placebo"; 
   value gender 
      1 = "M"
      2 = "F"
      3 = "U";
   value race
      1 = "White"
      2 = "Black"
      3 = "Other";
run;

data source.demographic;
infile datalines dlm='2C0D'x dsd missover;
length dob1 $10
       randdt1 $10;
input subject trt gender race orace $ dob1 $ randdt1 $;
dob=input(dob1,mmddyy10.);
randdt=input(randdt1,mmddyy10.);
format dob randdt mmddyy10.;
uniqueid = 'UNI' || put(subject,3.);
gender1=put(gender,gender.);
race1=put(race,race.);
trt1=put(trt,trt.);
label subject  = "Subject Number"
      trt      = "Treatment"
      gender   = "Gender"
      race     = "Race"
      orace    = "Oher Race Specify"
      dob      = "Date of Birth"
      uniqueid = "Company Wide Subject ID"
      randdt   = "Randomization Date";
drop dob1 randdt1 gender race;
rename gender1=gender race1=race;
datalines;
101,0,1,3,BRAZILIAN,2/5/1974,4/2/2010
102,1,2,1,,11/2/1946,2/13/2010
103,1,1,2,,5/1/1979,5/16/2010
104,0,2,1,,5/1/1972,1/2/2010
105,1,1,3,ABORIGINE,3/2/1979,4/20/2010
106,0,2,1,,5/1/1977,4/1/2010
201,1,1,3,LIBYAN,4/28/1949,6/11/2010
202,0,2,1,,1/13/1967,2/23/2010
203,1,1,2,,1/1/1971,6/10/2010
204,0,2,1,,4/17/1950,2/3/2010
205,1,1,3,HMONG,5/13/1978,4/13/2010
206,1,2,1,,2/9/1948,7/1/2010
301,0,1,1,,4/12/1941,2/20/2010
302,0,1,2,,7/2/1978,5/12/2010
303,1,1,1,,3/2/1967,2/19/2010
304,0,1,1,,3/3/1958,5/19/2010
305,1,1,1,,2/28/1966,6/10/2010
306,0,1,2,,1/2/1960,5/23/2010
401,1,2,1,,10/31/1970,6/13/2010
402,0,2,2,,10/12/1980,1/2/2010
;
run;
