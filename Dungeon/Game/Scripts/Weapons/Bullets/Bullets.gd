class_name Bullets extends Node2D

var direction

var SPEED = 5
var Pr
var Damage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func BulletImpact(body: Node2D) -> void:
	#print("Tocamos a:",body)
	#print(body.has_method("GetDamage"))
	if body.has_method("GetDamage") and body != Pr:
		body.GetDamage(Damage)
		queue_free()
	if body is TileMapLayer:
		queue_free()
