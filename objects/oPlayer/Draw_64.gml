var hp_percent = (hp / max_hp) * 100
draw_healthbar(16, 16, 166, 32, hp_percent, c_black, c_red, c_lime, 0, true, true)


draw_set_color(c_white)
draw_text(16, 40, "Score: " + string(score))