/* cap input rows for the captured run */
options obs=100;

/* stand-in for the repo's common.sas (not in the repo): defines the SOURCE library */
%macro common;
  libname source (work);
%mend common;
