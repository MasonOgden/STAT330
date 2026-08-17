/*****************************************************************************
* Name:        Mason Ogden
* Assignment:  Homework 1-3
*****************************************************************************/

*Demonstration of SAS as a calculator;
data math;

*We can use variables to compute the values of other variables.  However,
as long as we're doing math we can only use numeric variables.;

*Enter salary;
annualsalary = 60000;

*Enter rent;
monthlyrent = 1600;

*Calculate annual rent;
annualrent = monthlyrent * 12;

* Proportion of salary used for rent.;
rentprop = annualrent / annualsalary;

run;

*Print results;
proc print data = math;
run;

data math2;
		annual_salary = 4000;
		monthly_rent = 850;
		annual_rent = monthly_rent * 12;
		monthly_utilities = 100;
		annual_utilities = monthly_utilities * 12;
		rent_util_prop = (annual_rent + annual_utilities) / annual_salary;
run;

proc print data = math2;
run;
