extends CharacterBody2D
@export var attack_timer: Timer
@export var hit_box: CollisionShape2D
@export var sprite_2d: Sprite2D

const SPEED = 60
var hitboxflip=false
var Health = 50
var Damage = 20
var Focused

var AI=false

func _ready() -> void:
	attack_timer.timeout.connect(Attack)

func _physics_process(delta: float) -> void:
	if AI:
		if Health <=0:
			get_parent().EnemiesList.erase(self)
			queue_free()

		if 0> position.x-Global.Player.position.x:
			sprite_2d.flip_h = false
		else:	
			sprite_2d.flip_h = true
		
		hit_box.look_at(Global.Player.position)
		
		var direction = (Global.Player.global_position - global_position).normalized()
		#print(global_position.distance_to(Global.Player.global_position))
		if global_position.distance_to(Global.Player.global_position) <=300 and global_position.distance_to(Global.Player.global_position) >=30:
		
			velocity= direction * SPEED
		else:
			velocity *= 0

		move_and_slide()

func Attack():
	print("pegale")
	Focused.GetDamage(Damage)

func SpiderHitBox(body: Node2D) -> void:
	if body == Global.Player:
		attack_timer.start(1)
		Focused=body
	
func SpiderHitBoxExit(body: Node2D) -> void:
	if body == Global.Player:
		attack_timer.paused = true
		#Focused=null
	
func GetDamage(dmg:float) -> void:
	Health-=dmg
