x_speed = 0
y_speed = 0

if (keyboard_check(ord("D"))) {
    x_speed = movement_speed
}

if (keyboard_check(ord("A"))) {
    x_speed = -movement_speed
}

if (keyboard_check(ord("W"))) {
    y_speed = -movement_speed
}

if (keyboard_check(ord("S"))) {
    y_speed = movement_speed
}

if (x_speed != 0 || y_speed != 0) {
	facing_angle = point_direction(0, 0, x_speed, y_speed)
}

if (x_speed < 0) {
    image_xscale = 1 
} else if (x_speed > 0) {
    image_xscale = -1 
}

move_and_collide(x_speed, y_speed, [oSolid, oHoneyMan])

if (shoot_cooldown > 0) {
    shoot_cooldown -= 1
}

if (invincible_timer > 0) {
    invincible_timer -= 1
}

if (keyboard_check_pressed(ord("E")) && shoot_cooldown <= 0) {
    shoot_cooldown = 10 
    audio_play_sound(snd_shoot, 1, false)
	bullet = instance_create_layer(x, y, layer, oBullet)
		
	bullet.bullet_x = lengthdir_x(bullet.bullet_speed, facing_angle)
	bullet.bullet_y = lengthdir_y(bullet.bullet_speed, facing_angle)
	bullet.image_angle = facing_angle

}

if (place_meeting(x + 4, y, oHoneyMan) || place_meeting(x - 4, y, oHoneyMan) || place_meeting(x, y + 4, oHoneyMan) || place_meeting(x, y - 4, oHoneyMan)) {
    if (invincible_timer <= 0) {
        hp -= 20
        invincible_timer = 60

        with (oHoneyMan) {
            if (distance_to_object(other) < 24) {
                var away = point_direction(other.x, other.y, x, y)
                if (!place_meeting(x + lengthdir_x(12, away), y + lengthdir_y(12, away), oSolid)) {
                    x += lengthdir_x(12, away)
                    y += lengthdir_y(12, away)
                }
            }
        }
    }
}

if (hp <= 0) {
    room_restart()
}

if (!instance_exists(oHoneyMan) && !instance_exists(oSpawner)) {
    if (room_next(room) != -1 && !instance_exists(oSpawner)) {
        oFade.target_room = room_next(room)
		oFade.state = "out"
    }
}
