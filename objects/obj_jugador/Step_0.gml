// Movimiento horizontal
var hspd = 0;
if keyboard_check(vk_right) hspd = spd;
if keyboard_check(vk_left)  hspd = -spd;

// Cambiar poder con Q
if keyboard_check_pressed(ord("Q")) {
    if poder == "sol" {
        poder = "agua";
        image_blend = c_aqua;
    } else {
        poder = "sol";
        image_blend = c_orange;
    }
}

// Salto
if keyboard_check_pressed(vk_up) && en_suelo {
    vspd = -13;
}

// Gravedad
vspd += grav;

// Colisión vertical con plataforma
if place_meeting(x, y + vspd, obj_plataforma) {
    while !place_meeting(x, y + sign(vspd), obj_plataforma) y += sign(vspd);
    en_suelo = (vspd > 0);
    vspd = 0;
} else {
    y += vspd;
    en_suelo = false;
}

// Colisión horizontal con plataforma
if place_meeting(x + hspd, y, obj_plataforma) {
    while !place_meeting(x + sign(hspd), y, obj_plataforma) x += sign(hspd);
    hspd = 0;
}
x += hspd;

// Trampas (solo activas en room2)
if poder == "sol"  && place_meeting(x, y, obj_trampa_agua)   room_restart();
if poder == "agua" && place_meeting(x, y, obj_trampa_fuego)  room_restart();

// Muerte si cae fuera del room
if y > room_height + 100 room_restart();

// Animación
if !en_suelo {
    sprite_index = spr_salto;
} else if keyboard_check(vk_right) || keyboard_check(vk_left) {
    sprite_index = spr_caminar;
    image_speed = 1;
} else {
    sprite_index = spr_caminar;
    image_speed = 0; // quieto en frame 0
}

// Voltear según dirección
if keyboard_check(vk_right) image_xscale = 1;
if keyboard_check(vk_left)  image_xscale = -1;