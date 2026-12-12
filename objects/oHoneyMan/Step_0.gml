if (distance_to_object(oPlayer) > 4) {
    mp_potential_step_object(oPlayer.x, oPlayer.y, HoneyManS, oSolid)
}

var other_enemy = instance_place(x, y, oHoneyMan)
if (other_enemy != noone && other_enemy != id) {
    var push_dir = point_direction(other_enemy.x, other_enemy.y, x, y)
    if (!place_meeting(x + lengthdir_x(1, push_dir), y + lengthdir_y(1, push_dir), oSolid)) {
        x += lengthdir_x(1, push_dir)
        y += lengthdir_y(1, push_dir)
    }
}

if (flash_timer > 0) {
    flash_timer -= 1
}
