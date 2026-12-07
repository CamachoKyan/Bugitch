extends Area2D

func RoomHitBox(body: Node2D) -> void:
	print("el cuepo e: ",body)
	if body == Global.Player:
		Global.Player.set_collision_layer_value(14,true)
		Global.Player.set_collision_mask_value(14,true)
		for Enemie in get_parent().EnemiesList:
			Enemie.AI = true
	queue_free()
