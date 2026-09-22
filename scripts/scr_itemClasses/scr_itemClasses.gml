function Item () constructor{
	name = "";
	price = 0;
	description = "";
	spr = spr_empty;
	
	strAdd = 0;
	stmAdd = 0;
	agiAdd = 0;
	witAdd = 0;
	
	status = 0;
	monAdd = 0;
	energyAdd = 0;
	
}

function Food () : Item () constructor {
	strAdd = 0;
	stmAdd = 0;
	agiAdd = 0;
	witAdd = 0;
	
	status = 0;
	monAdd = 0;
	energyAdd = 0;
	
}

function Support () constructor {
	name = "";
	type = 0; //1 = Str, 2 = stam, 3 = agi, 4 = wit, 5 = extra
	spr = spr_empty
	eventList[0] = "";
	description = "";
}

function Clown () constructor {
	name = "";
	str = 0;
	stm = 0;
	agi = 0;
	wit = 0;
	eventList[0] = "";
}