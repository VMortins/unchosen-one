	var _chao = place_meeting(x,y + 1, obj_bloco);
	var _item_perto = place_meeting(x,y,obj_item)
	var _frente, _tras, _pulo, _pegar, _arremessar, _atacar


	_frente = keyboard_check(inputs.frente);
	_tras = keyboard_check(inputs.tras);
	_pulo = keyboard_check_pressed(inputs.pulo);
	_pegar = keyboard_check(inputs.pegar);
	_arremessar = mouse_check_button(inputs.arremessar);
	_atacar = mouse_check_button(inputs.atacar);

	velh = (_frente - _tras) * vel 
	if (velh !=0) {image_xscale = sign(velh)}

	if(keyboard_check(inputs.pegar) && item_atual == noone) {
	
	var item = instance_place(x,y,obj_item)
	if (item != noone) {
	item_atual = item
	}
	}
		if (item_atual != noone){
		item_atual.x = obj_player.x
		item_atual.y = y - sprite_height
		}
		var _arremessado = false
		if(mouse_check_button(inputs.arremessar) && _arremessado = false && item_atual != noone){
		var item = item_atual
		var _arremessado = true
		
		var alcance = item_atual.alcance
			var dano = item_atual.dano
			var duracao = item_atual.duracao
		
		if (_arremessado = true) {
			
		var angle = point_direction(x,y,mouse_x,mouse_y)
		item.speed = item.speed + (item.peso)
		item.direction = angle
		item.gravity = 0.5
		item.image_angle = random(720)
			
			var _hitbox_x = item_atual.x 
			var _hitbox_y = item_atual.y
			
		
		var hitbox = instance_create_layer(_hitbox_x, _hitbox_y, "itens", obj_hitbox);
		
		 hitbox.dano = dano
		 hitbox.alarm[1] = duracao
		 hitbox.direction = item.direction
		 hitbox.speed = item.speed
		 hitbox.gravity = item.gravity
		 hitbox.image_xscale = item.tamanho / 10
		 hitbox.image_yscale = item.tamanho / 10
		 
		 if (_arremessado = true && !place_meeting(x,y,obj_inimigo_pai)){
		hitbox.life = 100
		 }
		 else
		 {
	instance_destroy(obj_hitbox)
		 }
		 
} 
		item_atual = noone
		item.visible = true
		
		
		}
			
			
		if (mouse_check_button_pressed(inputs.atacar) && item_atual != noone) {
			item_atual.durabilidade -= 1
			
			var _cooldown = item_atual.peso
			
			
			var angle_mouse = point_direction(x,y,mouse_x,mouse_y)
			var alcance = item_atual.alcance
			var dano = item_atual.dano
			var duracao = item_atual.duracao
		
		
			if (item_atual.tipo = "melle")
			{
			 var _hitbox_x = x + lengthdir_x(alcance, angle_mouse);
			 var _hitbox_y = y + lengthdir_y(alcance, angle_mouse);
			 
		var hitbox = instance_create_layer(_hitbox_x, _hitbox_y, "itens", obj_hitbox);
		hitbox.image_angle = angle_mouse
		hitbox.dano = dano
		hitbox.alarm[0] = duracao
			}
			
		else 
			{
				var _projetil_x =  x + lengthdir_x(alcance, angle_mouse);
				var _projetil_y = y + lengthdir_y(alcance, angle_mouse);
				var _qual = item_atual.projetil
				
			var _projetil = instance_create_layer(_projetil_x,_projetil_y,"itens",_qual)
			_projetil.image_angle = angle_mouse
			_projetil.dano = dano
			_projetil.alarm[0] = duracao
			
			}
			
		if (item_atual.durabilidade <=0) {
			with (item_atual) instance_destroy()
			item_atual = noone
			}
		
		}
	if _chao {
	if _pulo {
	velv -= vel_jump
	}
	
	}
	velv += grav

	//colisão//
if(place_meeting(x+velh,y,obj_bloco)){
while(!place_meeting(x+sign(velh),y,obj_bloco)){
x+=sign(velh)
}

velh=0;

}

x+= velh

if(place_meeting(x,y+velv,obj_bloco)){
while(!place_meeting(x,y+sign(velv),obj_bloco)){
y+=sign(velv)
}

velv=0;

}

y+= velv

show_debug_message(item_atual)