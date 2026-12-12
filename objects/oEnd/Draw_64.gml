var cx = display_get_gui_width() / 2
var cy = display_get_gui_height() / 2

draw_set_halign(fa_center)
draw_set_valign(fa_middle)

draw_set_color(c_lime)
draw_text_transformed(cx, cy - 40, "YOU WIN!", 2, 2, 0)

draw_set_color(c_white)
draw_text(cx, cy + 10, "Final Score: " + string(score))
draw_text(cx, cy + 45, "Press ENTER or SPACE to play again")

draw_set_halign(fa_left)
draw_set_valign(fa_top)
