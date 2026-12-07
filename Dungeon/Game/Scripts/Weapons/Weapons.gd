class_name Weapons extends Node2D

var Damage:float
var Cooldown:float
var EnergyCost:float
var Buyed = false

var IsInInventory= false
var price

@export var area_collision: CollisionShape2D


func Attack():
	pass

func _process(delta: float) -> void:
	if IsInInventory == true:
		area_collision.disabled = true
	else:
		area_collision.disabled = false
