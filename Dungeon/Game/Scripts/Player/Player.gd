extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@export var WeaponSprite: Marker2D
@export var player_animations: AnimatedSprite2D
@export var sprite_2d: Sprite2D

var Inventory:Array = []
var GUN = preload("uid://bwl7pljod6fec").instantiate()
var Health = 100

func _ready() -> void:
	player_animations.play("idle")
	Global.Player = self
	WeaponSprite.add_child(GUN)
	#GUN.position = WeaponSprite.position
	Inventory.append(GUN)
	
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	
	if Health>0:
		if 0 > global_position.x - get_global_mouse_position().x:
			player_animations.flip_h = false
			sprite_2d.flip_v = false
		else:
			player_animations.flip_h = true
			sprite_2d.flip_v = true

	
	#WeaponSprite.look_at(get_global_mouse_position())
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
		var direction := Input.get_vector("ui_left","ui_right","ui_up","ui_down")
		if direction:
			velocity= direction * SPEED
			player_animations.play("default")
			
		else:
			player_animations.play("idle")
			
			velocity*=0
	else:
		player_animations.visible = false
	move_and_slide()
	
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and Input.is_action_just_pressed("Shoot"):
			#print("pilines")
			if !Inventory.is_empty():
				Inventory[0].Attack()


func GetDamage(Dmg:float) -> void:
	Health-=Dmg
	print("ayyy me pegaron")
	print("Daño resivido: ",Dmg)
	print("Vida: ",Health)
