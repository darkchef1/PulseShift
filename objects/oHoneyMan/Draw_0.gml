if (flash_timer > 0) {
	image_blend = c_red
} else {
	image_blend = c_white
}

draw_self()

if (hp < max_hp) {
    var hp_percent = (hp / max_hp) * 100
    draw_healthbar(x - 16, y - 24, x + 16, y - 20, hp_percent, c_black, c_red, c_yellow, 0, true, true)
}