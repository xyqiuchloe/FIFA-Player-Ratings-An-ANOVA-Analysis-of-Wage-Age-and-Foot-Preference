data mydata.fifadata;
	call streaminit(19);
	length wage $8 Preferred_Foot $5;
	do i=1 to 96;
		age = 18 + mod(i*7,20);
		w = 5 + mod(i*13,50);
		wage = cats("€", w, "K");
		if mod(i,3)=0 then Preferred_Foot="Left"; else Preferred_Foot="Right";
		overall = round(60 + w/5 + (age>=30)*2 + rand("normal",0,3));
		output;
	end;
	drop i w;
run;

data fifadata1;
	set mydata.fifadata;
	foot=0;
	agegroup=0;
	wagenumber=compress(wage, 'K');
	wagequan=compress(wagenumber, '€');
	wagegroup=0;

	if 15<=wagequan<=30 then
		wagegroup=1;

	if wagequan>30 then
		wagegroup=2;

	if age>=30 then
		agegroup=1;

	if Preferred_Foot='Right' then
		foot=1;
run;

data mydata.samplefifa;
	set fifadata1;
run;

proc anova data=mydata.samplefifa;
	class foot agegroup wagegroup;
	model overall=foot*agegroup*wagegroup;
	means foot*agegroup*wagegroup/ hovtest=bartlett;
	run;

proc anova data=mydata.samplefifa;
	class agegroup wagegroup;
	model overall=agegroup*wagegroup;
	means agegroup*wagegroup/ hovtest=bartlett;
	run;

proc anova data=mydata.samplefifa;
	class foot agegroup wagegroup;
	model overall=foot agegroup wagegroup foot*agegroup foot*wagegroup 
		agegroup*wagegroup foot*agegroup*wagegroup;
	run;

proc anova data=mydata.samplefifa;
	class foot agegroup wagegroup;
	model overall=agegroup wagegroup agegroup*wagegroup;
	run;
