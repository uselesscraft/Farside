draw_set_font(fnt_TextSmall)

draw_set_colour(c_black)

draw_set_halign(fa_left)
draw_set_valign(fa_top)

draw_set_alpha(image_alpha)

var length = (string_width(text) * 0.75) + 10

x = camera_get_view_x(view_camera[0]) + offsetx
y = camera_get_view_y(view_camera[0]) + 5

image_xscale = (length / sprite_get_width(sprite_index)) 

draw_self()

draw_text_transformed(x + 5, y + 3, text, 0.75, 0.75, 0)

draw_set_alpha(1)