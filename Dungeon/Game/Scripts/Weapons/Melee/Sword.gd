extends Weapons

var range:float
#@export var bullet_spawn: Marker2D
#@onready var HitBoxSword: Area2D = $Area2D
@export var HitBoxSword: Area2D
@export var sprite_2d: Sprite2D
@export var collision_shape_2d: CollisionShape2D

var Attacking = false

var HBEnemList=[]

var CanAttack = true

var Right
var Left

#is_instance_valid()
#const BULLET = preload("uid://cnhnss541pxjb")


func Attack():
	super.Attack()
	print("Aña")
	if CanAttack:
		
		for Enemies in HBEnemList:
			Enemies.GetDamage(Damage)
			print("Vamo a hacer daño a: ",Enemies)
			print("Daño: ",Damage)
	
func _ready() -> void:
	Damage =30
	EnergyCost = 2
	price=100
	Right = collision_shape_2d.position
	Left = -collision_shape_2d.position
	#self.position = Globa.Player
	
	
#func _unhandled_input(event: InputEvent) -> void:
	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT and Input.is_action_just_pressed("Shoot"):
			#Attack()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if IsInInventory:
		look_at(get_global_mouse_position())
	


func SwordHitBox(body: Node2D) -> void:
	
	if body.has_method("GetDamage") and body != Global.Player:
		print("Metimo a: ",body)
		HBEnemList.append(body)


func SwordHitBoxExit(body: Node2D) -> void:
	HBEnemList.erase(body)
