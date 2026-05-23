max_weapons = 3;
start_i=0;
function create_weapon(_dmg,_rate,_ammo,_sprite,_bullet,_scatter,_bulletspd,_name,_knockback) constructor
{
	dmg = _dmg;
	rate = _rate;
	ammo = _ammo;
	sprite = _sprite;
	bullet = _bullet;
	scatter = _scatter;
	bulletspd = _bulletspd;
	name = _name;
	knockback = _knockback;
};
global.weapons = 
{
	test : new create_weapon(2,0.1,20,spr_smg,"normal",8,5,"smg",2),
	test2 : new create_weapon(8,1.5,4,spr_bazooka,"normal",0,1,"bazooka",6),
	glock : new create_weapon(4,0.5,10,spr_glock,"normal",1,2,"Glock",3)
};



inv = array_create(0);
selected_item=-1;

weapons =[];