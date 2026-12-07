extends CharacterBody2D
@export var attack_timer: Timer
@export var hit_box: CollisionShape2D
@export var sprite_2d: Sprite2D

const SPEED = 150
var hitboxflip=false
var Health = 50
var Damage = 20
var Focused

var AI=false
@export var navigation_agent_2d: NavigationAgent2D
@export var path_update: Timer
const COIN = preload("uid://dhbijib10vdcv")
const ENERGY = preload("uid://cyvws8uvxgpfx")

func _ready() -> void:
	attack_timer.timeout.connect(Attack)
	navigation_agent_2d.target_position = Global.Player.global_position
	
func PathGenerator() -> void:
	navigation_agent_2d.target_position = Global.Player.global_position

func _physics_process(delta: float) -> void:
	if AI:
		var dir
		dir = to_local(navigation_agent_2d.get_next_path_position()).normalized()
			
		velocity = SPEED  * dir
		
		
		if Health <=0:
			for c in randi_range(0,4):
				var ORBE = ENERGY.instantiate()
				ORBE.global_position = global_position + Vector2(randi_range(-40,40),randi_range(-40,40))
				get_parent().get_parent().add_child(ORBE)
			get_parent().EnemiesList.erase(self)
			if randi_range(1,4)==1:
				for c in randi_range(0,4):
					var CO = COIN.instantiate()
					CO.global_position = global_position + Vector2(randi_range(-40,40),randi_range(-40,40))
					get_parent().get_parent().add_child(CO)
					
			queue_free()

		if global_position.x> Global.Player.global_position.x:
			sprite_2d.flip_h = true
		else:
			sprite_2d.flip_h = false
		
		hit_box.look_at(Global.Player.position)
		
		#var direction = (Global.Player.global_position - global_position).normalized()
		##print(global_position.distance_to(Global.Player.global_position))
		#if global_position.distance_to(Global.Player.global_position) <=300 and global_position.distance_to(Global.Player.global_position) >=30:
		#
			#velocity= direction * SPEED
		#else:
			#velocity *= 0

		move_and_slide()

func Attack():
	print("pegale")
	Global.Player.GetDamage(Damage)


func WolfHitBox(body: Node2D) -> void:
	if body == Global.Player:
		attack_timer.start()
		#Focused=body
	
func WolfHitBoxExit(body: Node2D) -> void:
	if body == Global.Player:
		attack_timer.stop()
		#Focused=null
	
func GetDamage(dmg:float) -> void:
	Health-=dmg
