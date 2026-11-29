hand_ind += sprite_get_speed(spr_menu_hand) / 60;

if (hand_ind >= sprite_get_number(spr_menu_hand))
    hand_ind -= hand_ind;

menu_move(menu_selected);

if (input_check_pressed_all("spin"))
{
    input_verb_consume("spin");
    menu_selected.functions[array_length(menu_selected.options) - 1]();
    audio_play_sound(snd_spin, 0, false);
}

var _str;

if (global.deadzone == 0)
    _str = "LOW";
else if (global.deadzone == 1)
    _str = "NORMAL";
else if (global.deadzone == 2)
    _str = "HIGH";

menu_game.options[1] = $"PAD DEADZONE: {_str}";

if (menu_selected == menu_game && selected_option == 1)
{
    var _xAxis = input_check_pressed_all("right") - input_check_pressed_all("left");

    if (_xAxis != 0)
    {
        audio_play_sound(snd_nab, 0, false);
        global.deadzone += _xAxis;
        global.deadzone = clamp(global.deadzone, 0, 2);
        ini_open("options.ini");
        ini_write_real("OPTIONS", "Gamepad Deadzone", global.deadzone);
        ini_close();
    }
}

_str = $"{obj_persistent.resW[global.resolution]}x{obj_persistent.resH[global.resolution]}";
menu_video.options[1] = $"RESOLUTION: {_str}";

if (menu_selected == menu_video && selected_option == 1)
{
    _xAxis = input_check_pressed_all("right") - input_check_pressed_all("left");

    if (_xAxis != 0)
    {
        audio_play_sound(snd_nab, 0, false);
        global.resolution -= _xAxis;
        global.resolution = clamp(global.resolution, 0, 4);

        with (obj_persistent)
            resize_resolution();

        ini_open("options.ini");
        ini_write_real("OPTIONS", "Resolution", global.resolution);
        ini_write_real("OPTIONS", "Fullscreen", window_get_fullscreen());
        ini_close();
    }
}

menu_video.options[2] = $"TEXTURE FILTER:  {bool_onoff(global.texfilter)}";
menu_video.options[3] = $"VSYNC: {bool_onoff(global.vsync)}";

menu_audio.options[0] = $"MASTER VOL: {global.master_vol * 100}%";
menu_audio.options[1] = $"BGM VOL: {global.bgm_vol * 100}%";
menu_audio.options[2] = $"SFX VOL: {global.sfx_vol * 100}%";

if (menu_selected == menu_audio && selected_option < 3)
{
    _xAxis = input_check_pressed_all("right") - input_check_pressed_all("left");

    if (_xAxis != 0)
    {
        if (selected_option != 1)
            audio_play_sound(snd_nab, 0, false);

        if (selected_option == 0)
            global.master_vol += 0.1 * _xAxis;
        else if (selected_option == 1)
            global.bgm_vol += 0.1 * _xAxis;
        else if (selected_option == 2)
            global.sfx_vol += 0.1 * _xAxis;

        global.master_vol = clamp(global.master_vol, 0, 1);
        global.bgm_vol = clamp(global.bgm_vol, 0, 1);
        global.sfx_vol = clamp(global.sfx_vol, 0, 1);
        global.master_vol = round(global.master_vol * 10) / 10;
        global.bgm_vol = round(global.bgm_vol * 10) / 10;
        global.sfx_vol = round(global.sfx_vol * 10) / 10;

        with (obj_persistent)
            set_audio();

        ini_open("options.ini");
        ini_write_real("OPTIONS", "Master Volume", global.master_vol);
        ini_write_real("OPTIONS", "BGM Volume", global.bgm_vol);
        ini_write_real("OPTIONS", "SFX Volume", global.sfx_vol);
        ini_close();
    }
}
