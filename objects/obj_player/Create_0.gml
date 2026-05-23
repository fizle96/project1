hsp = 0;
vsp = 0;
max_spd = 3;
total_hp=20;
hp=total_hp;
can_dmg=true;
cosm_hsp=0;
cosm_vsp=0;

key_up = keyboard_check(vk_up);
key_down = keyboard_check(vk_down);
key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);

state = "NORMAL";

hazards = [obj_enemy_par,obj_enemy_par2]

var layid = layer_get_id("lyr_solids2");
var mapid = layer_tilemap_get_id(layid)
wall = [obj_wall,mapid];

dash_dir=0;
dash_spd=4.5;
dash_dur=30;

//DONT CHANGE
timer=0;
rotation=0;
xscale=1;
yscale=1;