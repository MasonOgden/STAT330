/*****************************************************************************
* Name:        Mason Ogden
* Assignment:  Homework 1-2
*****************************************************************************/

* This is a comment;
/* This is a comment */

*Create second program;
data secondprogram;

* In general we use an = to assign values to variables. Variables are
tools for storing values and data to work with in SAS.;

* This is a numeric variable.;
annualsalary = 60000;

* This is a character variable. We must use quotes to specify the value of
a character variable. If the value has a single quote in it, then double
quotes must be used on the outside. Otherwise it doesn't matter.;
annualdollars = "$60,000";
run;

*Print second program;
proc print data = secondprogram;
run;

data my_salary_data;
		annual_salary = 500; /* this is so sad, numeric variable */
		annual_dollars = "$500"; /* character variable */
		num_years = 0; /* started in July, numeric variable */
		job_title = "research assistant"; /* character variable */
run;

proc print data = my_salary_data;
run;
