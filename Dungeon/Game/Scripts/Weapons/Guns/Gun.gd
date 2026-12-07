extends Weapons

var range:float
@export var bullet_spawn: Marker2D
@export var animated_sprite_2d: AnimatedSprite2D

const BULLET = preload("uid://cnhnss541pxjb")

func Attack():
	super.Attack()
	var Bul = BULLET.instantiate()
	Bul.global_position = bullet_spawn.global_position
	Bul.Pr = Global.Player
	#Bul.dir = (get_global_mouse_position() - Global.Player.global_position).normalized()
	Bul.Damage = Damage
	Global.CurrentLvlMap.add_child(Bul)
	#add_child(Bul)
func _ready() -> void:
	Damage =30
	EnergyCost=5
	price=100
	#self.position = Globa.Player
	
	
#func _unhandled_input(event: InputEvent) -> void:
	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT and Input.is_action_just_pressed("Shoot"):
			#Attack()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if IsInInventory:
		look_at(get_global_mouse_position())
		if 0 > global_position.x - get_global_mouse_position().x:
			animated_sprite_2d.flip_v=false
		else:
			animated_sprite_2d.flip_v=true
			
