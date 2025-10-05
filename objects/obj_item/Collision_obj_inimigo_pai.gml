if (obj_player.item_atual = noone && (other.object_index == obj_inimigo_pai || object_is_ancestor(other.object_index, obj_inimigo_pai))) {
if (!other.foi_atacado) { // Verifica se o inimigo já foi atacado
    other.foi_atacado = true; // Marca o inimigo como atacado
    other.vida -= dano; // Aplica o dano   
	}
}
instance_destroy()