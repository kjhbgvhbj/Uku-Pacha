var px = irandom_range(50, room_width - 50);
instance_create_layer(px, -50, "Instances", obj_piedra);
alarm[0] = room_speed * 2;