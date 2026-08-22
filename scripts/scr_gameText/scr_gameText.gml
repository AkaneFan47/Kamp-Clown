/// @param text_id
function scr_gameText(_text_id){

switch(_text_id){

	case"test1":
		scr_text("Do you like fortnite?");
		
			scr_options("Yeah","npc1 - yes")
			scr_options("No","npc1 - no")
		
		break;
		
		case "npc1 - yes":
			scr_text("Fortnitetyay");
		
			break;
		
		case "npc1 - no":
			scr_text("Fortnite2wdasfahgdasj?>??");
		
			break;		
		
		
	case"test2":
		scr_text("Fortnite2");
		scr_text("Fortnite2");
		break;

}

}