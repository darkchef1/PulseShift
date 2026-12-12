if (invincible_timer <= 0) {
    hp -= 20
    invincible_timer = 60
}

if (hp <= 0) {
    room_restart()
}