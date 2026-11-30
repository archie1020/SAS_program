**** define common SAS setings;
%common;

Options validVarName=any; 

/* sample of the rows in ae.xlsx (Sheet1), supplied inline instead of PROC IMPORT */
data temp;
length G H I $40;
input A B C D E F G & H & I &;
datalines;
101 1 1 1 40273 40273 CARDIAC DISORDERS  ATRIAL FLUTTER  RACING HEART BEAT
101 2 1 2 40334 40339 GASTROINTESTINAL DISORDERS  CONSTIPATION  CONSTIPATED
102 2 2 3 40224 40224 CARDIAC DISORDERS  CARDIAC FAILURE  CONGESTIVE HEART FAILURE
102 1 1 4 40224 40224 PSYCHIATRIC DISORDERS  DELIRIUM  DISORIENTED AND DELIRIOUS
103 1 1 5 40334 40334 CARDIAC DISORDERS  PALPITATIONS  HEART POUNDING
103 2 2 2 40364 40364 CARDIAC DISORDERS  TACHYCARDIA  ACCELERATED HEARTBEAT
201 3 2 4 40374 40384 GASTROINTESTINAL DISORDERS  ABDOMINAL PAIN  STOMACH PAIN
205 2 2 4 40281 40288 GASTROINTESTINAL DISORDERS  DYSPEPSIA  UPSET STOMACH
302 1 1 1 40452 40452 NERVOUS SYSTEM DISORDERS  CONVULSION  CONVULSIONS
;
run;

proc format;
     value aerel 
       1="not"
       2="possibly"
       3="probably";
     value aesev
       1="mild"
       2="moderate"
       3="severe";
     value aeacn
       1="drug stopped"
       2="dose reduced"
       3="dose increased"
       4="no dose change"
       5="unknown";
run;

data source.adverse;
set temp (rename=(A=subject B=_aerel C=_aesev D=aeaction E=aestart F=aeend G=bodysys H=prefterm I=aetext));

label subject  = "Subject Number"
      bodysys = "Body System of Event"
      prefterm  = "Preferred Term for Event"
      aerel    = "Relatedness: 1=not,2=possibly,3=probably"
      aesev    = "Severity/Intensity:1=mild,2=moderate,3=severe"
      aeaction = "Action taken: 1=drug stopped, 2=dose reduced, 3=dose increased, 4=no dose change, 5=unknown"
      aestart  = "AE Start date"
      aeend    = "AE End date"
      aeser  = "Serious AE?"
      aetext   = "Event Verbatim Text"
      uniqueid = "Company Wide Subject ID";
   
uniqueid = 'UNI' || put(subject,3.);
usubjid = left(uniqueid);
aeterm = left(aetext);
aedecod = left(prefterm);
aebodsys = left(bodysys);
aesev = put(_aesev,aesev.);
aeacn = put(aeaction,aeacn.);
aerel = put(_aerel,aerel.);
aestdtc = put(aestart,yymmdd10.);
aeendtc = put(aeend,yymmdd10.);
aeser = 'N';
run;

/*examine data types of the input data*/
proc contents data=source.adverse;
   run;

proc print data=source.adverse;
   run;
