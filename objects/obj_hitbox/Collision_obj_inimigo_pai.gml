if (other.object_index == obj_inimigo_pai || object_is_ancestor(other.object_index, obj_inimigo_pai)) {
    // Aplica dano ao inimigo
    other.vida -= dano;}