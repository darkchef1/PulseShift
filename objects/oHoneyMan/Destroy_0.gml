score += 100
effect_create_above(ef_explosion, x, y, 0, c_yellow)
audio_play_sound(snd_die, 1, false)

if (irandom(3) == 0) {
	instance_create_layer( x, y, layer, oHealthPickup)
}