/// @param text_id
function scr_gameText(_text_id){

switch(_text_id){

	case"test1":
		scr_text("Hi, Im toccata", "toccata", 2, 2);
			scr_textShake(7,14)
		scr_text("Do you. like. fortnite?", "toccata", 12,4);
		
			scr_options("Yeah","npc1 - yes")
			scr_options("No","npc1 - no")
		
		break;
		
		case "npc1 - yes":
			scr_text("Fortnite Yay! Yay! Yay? Yay ayay", "toccata",1,1);
			scr_text("I love...fortnite!", "toccata", 4,5);
			scr_textColor(2,6,c_red,c_red,c_white,c_white);scr_textColor(9,17,c_blue,c_blue,c_white,c_white)
			scr_text("I love fortnite again!", "toccata", 5,3);
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Faslkdhadgsajkdahigutfvyhbj guftyghortnite2 Fortnite2Fortnite2Fortnite2 ortnite2Fortnite2Fortnite2 Fortnite2 Fortnite2Fortnite2 Fortnite2", "toccata")
			scr_textFloat(7,14)
			
			break;
		
		case "npc1 - no":
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			scr_text("Fortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??");
			break;		
			
		
	case"test2":
		scr_text("Fortnite 2. lol!! thats... good");
		scr_text("Fortnite is a pretty good gamelol", "jello");
		scr_text("Fortnite is a pretty good gamelol test test test test test tortnite2wdasfahg Fortniteortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??2 Fortniteortnite2wdasfahg Fortnite2 Fortnite2 Fortnite2 Fortnite2 ?>??2 Fortnite2 Fortnite2", "ring");
		break;

}

}