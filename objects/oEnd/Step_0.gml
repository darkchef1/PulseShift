if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
    if (oFade.state == "idle") {
        oFade.target_room = rm_title
        oFade.state = "out"
    }
}