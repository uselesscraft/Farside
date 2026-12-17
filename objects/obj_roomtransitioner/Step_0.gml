audio_sound_gain(mus_mainmenu, 0, 240)

if (fadein) {
	alpha += 0.05
	
	if (alpha >= 2) {
		fadein = false
	}
} else {
	alpha -= 0.05
	
	if (room != room_one) {
		room_goto(room_one)
	}
	
	if (alpha <= 0) {
		instance_destroy()
	}
}