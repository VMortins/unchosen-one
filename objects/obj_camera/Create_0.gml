resolution_width = 1280;
resolution_heigth = 720;
resolution_scale = 3;
global.view_widht = resolution_width / resolution_scale;
global.view_heigth = resolution_heigth / resolution_scale;
view_target = obj_player
view_spd = 0.1
window_set_size(global.view_widht * resolution_scale, global.view_heigth * resolution_scale)
surface_resize(application_surface,global.view_widht * resolution_scale,global.view_heigth * resolution_scale);
display_set_gui_size (global.view_widht, global.view_heigth);