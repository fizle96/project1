skip_id=obj_enemy_manager;

following=false;
follow=noone;

cam_x = 0;
cam_y = 0;

int_x = 0;
int_y = 0;

camera = view_camera[0];
cam_width=camera_get_view_width(camera);
cam_height=camera_get_view_height(camera);
current_room=noone;
xto=0;
yto=0;
strength=0;
shaking = false;
shake_time=0;
setting_pos=false;
pos_x=0;
pos_y=0;

current_width=cam_width;
current_height=cam_height;

zooming=false;
start_width=cam_width;
start_height=cam_height;
new_width=cam_width;
new_height=cam_height;
zoom_duration=0;
zoom_timer=0;
run_once=false;

padding=false;
start_x=camera_get_view_x(camera);
start_y=camera_get_view_y(camera);
new_y=start_x;
new_y=start_y;
padding_duration=0;
padding_timer=0;
run_once2=false;