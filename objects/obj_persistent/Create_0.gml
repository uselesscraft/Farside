/// @description set up super duper veryveryvery important data
// You can write your code in this editor

//set up
randomise()

event_user(0)
event_user(1)

global.flags = array_create(100, false)

global.threshold = 0.25

//textbox
global.talking = false
global.textboxfinish = false
global.globalsound = snd_Click

//gameplay
global.climbing = false
global.playercontrol = true

//mouse
window_set_cursor(cr_none)
cursor_sprite = spr_cursor

mouselastx = mouse_x
mouselasty = mouse_y

mousetimer = 60

//debug???
global.inide = false //stands for ide djisfadafgh

//battle
global.battle = false