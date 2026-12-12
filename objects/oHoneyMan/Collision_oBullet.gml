instance_destroy(other)
hp -= 1
flash_timer = 6
audio_play_sound(snd_hit, 1, false)

if (hp <= 0) {
    instance_destroy()
}