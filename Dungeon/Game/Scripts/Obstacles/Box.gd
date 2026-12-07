extends CharacterBody2D

var Health=0.1

func _process(_delta: float) -> void:
	if Health<=0:
		queue_free()

func GetDamage(dmg:float) -> void:
	Health-=dmg
