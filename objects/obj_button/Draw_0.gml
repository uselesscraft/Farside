draw_set_font(fnt_TextSmall)

draw_set_halign(fa_center)
draw_set_valign(fa_middle)

if (sprite_index == spr_button) {
	draw_set_colour(c_black)
} else {
	draw_set_colour(c_white)
}

draw_self()

draw_text_transformed(x, y - 1, text, 0.5, 0.5, 0)

draw_set_halign(fa_left)
draw_set_valign(fa_top)

