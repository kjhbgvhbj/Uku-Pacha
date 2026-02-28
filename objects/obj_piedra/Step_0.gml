y += vspd;

if place_meeting(x, y, obj_jugador) room_restart();

if y > room_height + 50 instance_destroy();