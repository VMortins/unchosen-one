
if (tempo <= 720){
tempo++;
}
else
{
instance_destroy()
}
if (instance_exists(obj_projcostela) and speed < vel_max and maximo = false){
maximo = false
if (timer_aceleracao < 300){
speed += 0.05;
timer_aceleracao += 1
}

}
else
{
	
	maximo = true

		if(maximo = true and speed > -vel_max){
 if(timer_volta < 300){
		speed -= 0.05;
		timer_volta += 1
 }

	}
}


	show_debug_message(speed)
	show_debug_message(maximo)