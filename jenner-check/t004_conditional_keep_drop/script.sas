/*****************************************************************************
* Name:        Mason Ogden
* Assignment:  Homework 1-4
*****************************************************************************/

data moremath;

annualsalary = 60000;
monthlyrent = 1600;
annualrent = monthlyrent * 12;

* Proportion of salary used for rent.;
rentprop = annualrent / annualsalary;

* Suppose rent should only reasonably make up 30% of your salary.
We can check this condition in the following way. If our proportion
is less than or equal to .3 then your proportion spent is reasonable,
otherwise it is not.;
if rentprop <= .3 then reasonable = "YES";
else reasonable = "NO";

* In general we can combine multiple IF/THEN/ELSE statements.;
if annualsalary <= 40000 then paylevel = "low";
else if annualsalary <= 80000 then paylevel = "medium";
else paylevel = "high";

* Removes the monthlyrent and annualrent variables.;
drop monthlyrent annualrent;

* Another way to achieve the same thing.;
*keep annualsalary rentprop reasonable paylevel;

run;

proc print data = moremath;
run;

data moremath2;
		annual_salary = 4000;
		monthly_rent = 850;
		annual_rent = monthly_rent * 12;
		monthly_util = 100;
		annual_util = monthly_util * 12;
		rent_util_prop = (annual_util + annual_rent) / annual_salary;

		if (annual_rent / annual_salary) <= 0.30 then rent_reasonable = "YES";
		else rent_reasonable = "NO";

		if (annual_util / annual_salary) < 0.01 then util_reasonable = "YES";
		else util_reasonable = "NO";

		keep annual_salary rent_util_prop rent_reasonable util_reasonable;

run;

proc print data = moremath2;
run;
