


if (distance_to_object(obj_player)<= raio_visao) {
estado = "perseguindo"
}
switch (estado) {
    case "idle":
        // Comportamento parado
        break;

    case "perseguindo":
        // Persegue o jogador
        move_towards_point(obj_player.x, obj_player.y, speed);
        break;
}


	 
if (vida <= 0) {
instance_destroy()
}

//show_debug_message(vida)