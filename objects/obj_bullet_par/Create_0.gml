item = global.weapons.test;
spd = 3;
hsp=0;
vsp=0;
player=obj_player;
var layid = layer_get_id("lyr_solids2");
var mapid = layer_tilemap_get_id(layid);

_solid=[obj_wall,mapid,obj_warp,obj_enemy_par,obj_enemy_par2]
dmg=0;