depth=-99999;

function create_enemy(_view_range,_attack_range,_modules) constructor{
	modules=_modules;
	attack_range=_attack_range;
	view_range=_view_range;
}
global.enemies={
	dummy : new create_enemy(128,32,{
		chase : function(){return chase_mindless(2)},
		attacks : [function(){return attack_tackle(120,2,5,0.1)},function(){return attack_tackle(240,2,5,0.1)}]
		}),
};

delay=[];
