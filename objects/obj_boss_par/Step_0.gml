




if (place_meeting(x+hsp,y,wall)){
	while (!place_meeting(x+sign(hsp),y,wall)){
		x+=sign(hsp);
	}
	hsp = 0;
}
if (place_meeting(x,y+vsp,wall)){
	while (!place_meeting(x,y+sign(vsp),wall)){
		y+=sign(vsp);
	}
	vsp=0;
}

x+=hsp
y+=vsp