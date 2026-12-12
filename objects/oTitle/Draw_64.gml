var cx = display_get_gui_width() / 2
var cy = display_get_gui_height() / 2

draw_set_halign(fa_center)
draw_set_valign(fa_middle)

draw_set_color(c_yellow)
draw_text_transformed(cx, cy - 40, "BEAR VS HONEYMAN", 2, 2, 0)

draw_set_color(c_white)
draw_text(cx, cy + 20, "Press ENTER or SPACE to start")
draw_text(cx, cy + 50, "Move: WASD   Shoot: E")


draw_set_halign(fa_left)
draw_set_valign(fa_top)
