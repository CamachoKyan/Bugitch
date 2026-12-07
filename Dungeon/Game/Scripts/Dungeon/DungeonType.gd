class_name DungeonType extends Node2D
const RoomHitBox = preload("uid://b7oplfr3od4ih")

#var Types=["Dungeon","Store","Chest","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon"]
var Types=["Dungeon","Store","Chest","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon"]
#var Types=["Store"]

var Size:Vector2i
var Position:Vector2i
var Type
var CenterPosition = (Position + Vector2i.ONE) * 71 -Vector2i(40,40)
var RHitbox
var HitBoxDetection

var EnemiesList:Array

var ConectionDir:Array
var Conections:Array #= [Vector2i.UP,Vector2i.RIGHT,Vector2i.DOWN,Vector2i.LEFT]

var ConectedRooms:Array

var ActualRound
var TRounds

func _ready() -> void:
	ActualRound =0
	TRounds = randi_range(0,4)

	if Type == "Dungeon":
			RHitbox = RoomHitBox.instantiate()
			RHitbox.scale = Size * 30
			add_child(RHitbox)
			GenerateRound()
			for n in 30:
			
				const BOX = preload("uid://6wgauj1psutr")
				var caja = BOX.instantiate()
				caja.global_position = global_position+(Vector2(randi_range(-Size.x+1,Size.x-1),randi_range(-Size.y+1,Size.y-1)) *16)
				get_parent().add_child(caja)
			
	elif Type =="Store":
		const STORE = preload("uid://dyverwva81cdl")
		var stores= STORE.instantiate()
		add_child(stores)
	elif Type=="Exit":
		const WIN_DETECTOR = preload("uid://mlsgh8erkmb2")
		var wd = WIN_DETECTOR.instantiate()
		add_child(wd)
		

func _process(delta: float) -> void:
	if ActualRound < TRounds and EnemiesList.is_empty() and Type == "Dungeon":
		ActualRound+=1
		GenerateRound(true)
	elif ActualRound<=TRounds and EnemiesList.is_empty() and Type == "Dungeon":
		Global.Player.set_collision_layer_value(14,false)
		Global.Player.set_collision_mask_value(14,false)
		queue_free()

func GenerateRound(AI:bool = false) -> void:
	for spoo in randi_range(3,6):
				const WOLF = preload("uid://b8m5txqwp0b8d")
				const SPIDER = preload("uid://bqqq8xt5d4atl")
				var enemieees = [WOLF,SPIDER]
				var EnemieToSpawn = enemieees.pick_random().instantiate()
				EnemieToSpawn.AI = AI
				EnemieToSpawn.position =  (Vector2(randi_range(-Size.x+1,Size.x-1),randi_range(-Size.y+1,Size.y-1)) *16)
				EnemiesList.append(EnemieToSpawn)
				add_child(EnemieToSpawn)

func CreateRoom():
	#Size = Vector2i(randi_range(7,21),randi_range(7,21))
	Size = Vector2i(randi_range(14,21),randi_range(14,21))
	#71
