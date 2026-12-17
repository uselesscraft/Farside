var scenetree = [
	[CUTSCENE.SET_VARIABLE, obj_mainchara, "canmove", false],
	[CUTSCENE.SET_VARIABLE, obj_camera, "freeze", true],
	[CUTSCENE.CHARACTER_SPRITE, obj_mainchara, spr_eliasdown],
	[CUTSCENE.AUDIO, snd_phonering, false],
	[CUTSCENE.WAIT, 60],
	[CUTSCENE.CHARACTER_SPRITE, obj_mainchara, spr_eliasphone],
	[CUTSCENE.WAIT, 10],
	[CUTSCENE.TEXT, text, 1],
	
]

if (place_meeting(x, y, obj_mainchara) and global.flags[BIRD_FLAG] == false) {
	if (interactkey()) {
		if (!instance_exists(obj_cutscene)) {
			var cutscene = instance_create_depth(0, 0, 0, obj_cutscene)
			cutscene.scenearray = scenetree
			
			global.flags[BIRD_FLAG] = true
		}
	}
}