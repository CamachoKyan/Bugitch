extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -400.0
@export var WeaponSprite: Marker2D
@export var player_animations: AnimatedSprite2D
@export var sprite_2d: Sprite2D
@export var protection_timer: Timer

var Inventory:Array = []
var GUN = preload("uid://bwl7pljod6fec").instantiate()
var SWORD = preload("uid://c67xjasut5ua2").instantiate()

var Hand =0

var MaxHealth=100
var Health = 100
var MaxProtection = 100
var Protection = 100
var MaxEnergy = 200
var Energy = 200
var ItemB
var ProtectionRegen = false

func _ready() -> void:
	#Global.Coins =2300
	player_animations.play("idle")
	Global.Player = self
	
	Global.Player.Inventory.append(SWORD)
	Global.Player.WeaponSprite.add_child(SWORD)
	SWORD.IsInInventory=true
	#WeaponSprite.add_child(SWORD)
	#WeaponSprite.add_child(GUN)
	#GUN.position = WeaponSprite.position
	
	#Inventory.append(SWORD)
	#Inventory.append(GUN)
	

func _physics_process(delta: float) -> void:
	if !Inventory.is_empty():
		if Hand ==0:
			Global.Player.WeaponSprite.get_child(0).visible=true
			if is_instance_valid(Global.Player.WeaponSprite.get_child(1)):
				Global.Player.WeaponSprite.get_child(1).visible=false
		else:
			Global.Player.WeaponSprite.get_child(0).visible=false
			if is_instance_valid(Global.Player.WeaponSprite.get_child(1)):
				Global.Player.WeaponSprite.get_child(1).visible=true
		
			
	
	if Protection < MaxProtection  and !ProtectionRegen:
		ProtectionRegen=true
		protection_timer.start()
	elif ProtectionRegen and Protection>= MaxProtection:
		ProtectionRegen=false
		Protection = MaxProtection
		protection_timer.stop()
		
		
	
	if Health>0:
		if 0 > global_position.x - get_global_mouse_position().x:
			player_animations.flip_h = false
			#sprite_2d.flip_v = false
		else:
			player_animations.flip_h = true
			#sprite_2d.flip_v = true

	
	#WeaponSprite.look_at(get_global_mouse_position())
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
		var direction := Input.get_vector("Left","Right","Up","Down")
		if direction:
			velocity= direction * SPEED
			player_animations.play("default")
			
		else:
			player_animations.play("idle")
			
			velocity*=0
	else:
		player_animations.visible = false
		get_tree().change_scene_to_file("res://Game/Scenes/UI/GameOver/GameOver.tscn")
	move_and_slide()
	
	if Input.is_action_just_pressed("Interaction"):
		if InteractWith and Global.Coins>= Global.UI.itemprice:
			Global.Coins-=Global.UI.itemprice
			InteractWith.Buy(ItemB)
			
	if Input.is_action_just_pressed("Switch") and !Inventory.is_empty():
		if Hand==0:
			Hand=1
		else:
			Hand=0
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and Input.is_action_just_pressed("Shoot"):
			#print("pilines")
			print(Energy)
			
			#Preguntar por el sistema de Energia
			#De lo contrario golpear a melee, mismo tamaño que area de interaccion
			if !Inventory.is_empty():
				if Energy>=Inventory[Hand].EnergyCost:
					Inventory[Hand].Attack()
					Energy-=Inventory[Hand].EnergyCost
					

func GetDamage(Dmg:float) -> void:
	if Protection>0:
		Protection-=Dmg
	else:
		Health-=Dmg
		
	print("ayyy me pegaron")
	print("Daño resivido: ",Dmg)
	print("Vida: ",Health)


func Regeneration() -> void:
	Protection+=10
	print("regen")

var InteractWith

func Interaction(body: Node2D) -> void:
	print("Interaction: ", body)
	if body is Drops:
		match body.Type:
			"Energy":
				Energy+= body.Energy
			"Coin":
				Global.Coins+=body.Coin
		body.queue_free()
	if body.has_meta("Store"):
		var item = body.get_parent()
		item.ToShow(body)
		InteractWith=item
		ItemB=body
		
	


func InteractionExited(body: Node2D) -> void:
	if body.has_meta("Store"):
		InteractWith=null
		ItemB=null
		Global.UI.ToHide()
