switch global.menuindex {
	case 0:
		obj_arrow._y = 94
	break
	
	case 1:
		obj_arrow._y = 122
	break
	
	case 2:
		obj_arrow._y = 151
	break
}

obj_arrow.hor_sfx = false 
obj_arrow.ver_sfx = true

if (movemenu(MOVE_FUNCTION.DOWN)) {
	global.menuindex++
}

if (movemenu(MOVE_FUNCTION.UP)) {
	global.menuindex--
}

if (global.menuindex > 2) {
	global.menuindex = 0
}
if (global.menuindex < 0) {
	global.menuindex = 2
}

if (interactkey()) {
	switch global.menuindex {
		case 0:
			if (!instance_exists(obj_roomtransitioner)) {
				instance_create_depth(0, 0, 0, obj_roomtransitioner)
			}
		break
	
		case 1:
			//no settings for you screw you!
		break
	
		case 2:
			call_later(0.5, time_source_units_seconds, function() {
				game_end()
			}, false)
			
			audio_sound_gain(mus_mainmenu, 0, 240)
		break
	}
}