/*****************************************************************************
* Name:        Mason Ogden
* Assignment:  Homework 1-5
*****************************************************************************/

data bills;
rent = 1600;
util = 150;
food = 550;

* To add them up we could simply use what we learned in the previous lesson.;
totalbills = rent + util + food;

* We could also use the SAS function sum().;
sumbills = sum(rent, util, food);

run;

proc print data = bills;

* This gives the output a title.  The title printed will remain the same
for all output, until you re-specify TITLE statement.;
title "Output 1";

run;

data datefun2;
		my_birthday = mdy(10, 29, 1998);
		days_alive = datdif(my_birthday, '01JAN2024'd, 'act/act');
		years_alive = yrdif(my_birthday, '01JAN2024'd, 'act/act');
		week_day = weekday(my_birthday);

run;

proc print data = datefun2;
		title "Output 3";
run;
