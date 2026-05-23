var iSize = 30;
var jSize = 20;
room_max=irandom_range(9,13)
room_amt = 1;


rooms = array_create(iSize);
for (var i = iSize-1; i >= 0; --i) {
    rooms[i] = array_create(jSize, 0);
}
start=[15,10]
rooms[15,10]=1;
queue=[start];
dead_end=[];
boss=[-1,-1];
randomise();
room_assets=[rm_roomgen_grass1,rm_roomgen_grass2];

room_data = {};
var coord_key = string(start[0])+","+string(start[1])
					
room_data[$ coord_key]=new create_room(start,rm_roomgen_grass1,random_get_seed(),true);


function create_biome(_environment,_enemies,_enemiesmax,_bossrm) constructor
{
	environment = _environment;
	enemies = _enemies;
	exemiesmax=_enemiesmax
	bossrm=_bossrm;
};

global.biomes = 
{
	grass : new create_biome([obj_bush,obj_tree],[global.enemies.dummy],5,rm_boss1),
};

biome_current=global.biomes.grass;
function create_room(_coords,_room_asset,_seed,_completed) constructor
{
	room_asset=_room_asset;
	coords=_coords;
	seed=_seed;
	completed = _completed
};
if instance_number(obj_procedural_generation)=1{ 
global.targetx=room_width/2;
global.targety=room_height/2;
}

current_room=start;




