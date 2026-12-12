if (enemies_left > 0) {
	spawn_timer -= 1
	
	if (spawn_timer <= 0) {
		var spawn_dir = irandom(369)
		var spawn_x = x + lengthdir_x(24, spawn_dir)
		var spawn_y = y +lengthdir_y(24, spawn_dir)
		
		instance_create_layer(x, y, layer, oHoneyMan)
		enemies_left -= 1
		spawn_timer = 180
	}
} else {
	instance_destroy()
}
	