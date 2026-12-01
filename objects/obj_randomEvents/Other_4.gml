/*if !(global.turnEvent == ""){
create_textbox(global.turnEvent)
}*/
if global.eventTime {
	if (irandom(1)== 0) {
	text_id = global.events[irandom(array_length(global.events) - 1)]
	create_textbox(text_id)
	}else{
	global.eventTime = false;
	}

}

