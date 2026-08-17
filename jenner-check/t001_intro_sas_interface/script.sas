/*****************************************************************************
* Name:        Mason Ogden
* Assignment:  Homework 1-1
*****************************************************************************/

data firstprogram;
greeting = "Hello World!";
run;

proc print data = firstprogram;
run;

data my_data;
		value = "SASsy";
run;

proc print data = my_data;
run;
