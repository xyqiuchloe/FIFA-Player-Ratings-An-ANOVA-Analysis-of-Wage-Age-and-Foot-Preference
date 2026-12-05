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

proc sgplot data=mydata.samplefifa;
	vbox overall/category=foot;
run;

proc sgplot data=mydata.samplefifa;
	vbox overall/category=agegroup;
run;

proc sgplot data=mydata.samplefifa;
	vbox overall/category=wagegroup;
run;

data fifainfluential;
	set mydata.samplefifa;
	wageage=wagegroup*agegroup;
	wagefoot=wagegroup*foot;
	agefoot=agegroup*foot;
	footwageage=foot*wagegroup*agegroup;
run;

proc print data=fifainfluential(obs=10);
run;
