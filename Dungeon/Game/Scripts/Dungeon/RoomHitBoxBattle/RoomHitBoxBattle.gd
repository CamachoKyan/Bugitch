extends Area2D
@export var HitBox: CollisionShape2D

var EnemiesOnRoom:Array=[]
var PlayerDetected = false

var phases

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print("Hitbox: ",HitBox.shape.get_rect())
	#var asa = HitBox.shape.set_shape()
	phases = randi_range(1,4)
	print("Listo")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func RoomHitBox(body: Node2D) -> void:
	print(body)
	if body == Global.Player:
		for Enemie in get_parent().EnemiesList:
			Enemie.AI = true
