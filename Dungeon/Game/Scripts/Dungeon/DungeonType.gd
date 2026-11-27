class_name DungeonType extends Node2D
const RoomHitBox = preload("uid://b7oplfr3od4ih")

var Types=["Dungeon","Store","Chest","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon","Dungeon"]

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
#spawnear en 15 15 + distancia entre centro sala 45
func _ready() -> void:
	pass
	#Size = randi_range(5,12)
	#
	#for n in 3:
		#if Conections[n] + Position < Vector2.ZERO:
			#print("A")
			
	if Type == "Dungeon":
			RHitbox = RoomHitBox.instantiate()
			#RHitbox.position = position
			#RHitbox.position += 16*Vector2(.5,.5)
			#print("Pos de la HitBox: ",CreateRoomPos)
			RHitbox.scale = Size * 28
			
			add_child(RHitbox)
			
			#print("arañita en: ",CreateRoomPos)
			for spoo in range(2,3):
				print("arañita ",spoo)
				const SPIDER = preload("uid://bqqq8xt5d4atl")
				var spooder = SPIDER.instantiate()
				
				#print(RoomHitBox)
				#print(RoomHitBox)
				#spooder.position = global_position + (Vector2(randi_range(-6,6),randi_range(-6,6)) *16)
				EnemiesList.append(spooder)
				add_child(spooder)


func CreateRoom():
	#Size = Vector2i(randi_range(7,21),randi_range(7,21))
	Size = Vector2i(randi_range(14,21),randi_range(14,21))
	#71
	
#func _process(delta: float) -> void:
	#if Type == "Dungeon"
		#if RHitbox.PlayerDetected:
			#for En in EnemiesList:
				#En.AI = true
	
