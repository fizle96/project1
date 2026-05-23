
if !surface_exists(lighting_surf){
lighting_surf=surface_create(display_get_gui_width(),display_get_gui_height());
}
else{
surface_set_target(lighting_surf);

draw_clear_alpha(ambient_color,ambient_alpha)

gpu_set_blendmode(bm_subtract);
draw_circle_color(
(obj_player.x-camera_get_view_x(obj_camera.camera))*(display_get_gui_width()/camera_get_view_width(obj_camera.camera)),
(obj_player.y-camera_get_view_y(obj_camera.camera))*(display_get_gui_height()/camera_get_view_height(obj_camera.camera)),
32*(display_get_gui_width()/camera_get_view_width(obj_camera.camera)),
color,
ambient_color,
false
);

surface_reset_target();


gpu_set_blendmode_ext(bm_dest_color,bm_zero);
draw_surface(lighting_surf,0,0);
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
}

