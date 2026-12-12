if (state == "out") {
    alpha += fade_speed
    if (alpha >= 1) {
        alpha = 1
        room_goto(target_room)
        state = "in"
    }
} else if (state == "in") {
    alpha -= fade_speed
    if (alpha <= 0) {
        alpha = 0
        state = "idle"
    }
}
