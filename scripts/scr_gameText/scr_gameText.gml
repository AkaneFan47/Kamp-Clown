/// @param text_id
function scr_gameText(_text_id){

switch(_text_id){

	case"test1":
		scr_text("Hi, Im toccata", "toccata", 2, 2);
		scr_text("Do you. like. fortnite?", "toccata", 12,4);
		
			scr_options("Yeah","npc1 - yes")
			scr_options("No","npc1 - no")
		
		break;
		
		case "npc1 - yes":
			scr_text("Fortnite Yay! Yay! Yay? Yay ayay", "toccata",1,1);
			scr_text("I love...fortnite!", "toccata", 4,5);
			scr_text("I love fortnite again!", "toccata", 5,3);
			
		
			break;
		
		case "npc1 - no":
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			break;		
			
		
	case"test2":
		scr_text("Fortnite 2. lol!! thats... good");
		scr_text("Fortnite is a pretty good gamelol");
		scr_text("Fortnite is a pretty good gamelol test test test test test tortnite2wdasfahg Fortniteortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??2 Fortniteortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??2 Fortnite2 Fortnite2");
		break;

}

}