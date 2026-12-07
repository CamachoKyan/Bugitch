extends Node

@export var DungeonTileMap: TileMapLayer
@export var player: CharacterBody2D

var RHitbox 

#region Generador de Salas
func _ready() -> void:
	AudioController.Playing()
	
	Global.CurrentLvlMap = self

	var Conections= [Vector2i.UP,Vector2i.RIGHT,Vector2i.DOWN,Vector2i.LEFT]
	
	var RoomsAmount=14
	
	var Rooms:Array
	var RoomsPosition:Array
	var dir
	var StartRoom = DungeonType.new()
	StartRoom.Position = Vector2i(randi_range(0,4),randi_range(0,4))
	#StartRoom.Position = Vector2(0,1)
	StartRoom.Type="Start"
	StartRoom.Size = Vector2.ONE *7
	
	print("Posición de Inicio: ",StartRoom.Position)
	
	for n in Conections:
		if (StartRoom.Position.x + n.x <=4 and StartRoom.Position.x + n.x >=0 and StartRoom.Position.y + n.y <=4 and StartRoom.Position.y + n.y >=0 ):
			StartRoom.Conections.append(n)
	
	Rooms.append(StartRoom)
	RoomsPosition.append(StartRoom.Position)
	
	print("Conexiones: ",StartRoom.Conections)
	
	for n in RoomsAmount:
		var LastRoom= Rooms[n]
		var RoomToGenerate = DungeonType.new()
		var RoomPos = Rooms[Rooms.size()-1].Position
		RoomToGenerate.Size = Vector2i(randi_range(14,21),randi_range(14,21))
		print(RoomToGenerate.Size)
		if Rooms[n].Conections.is_empty():
			printerr("Ta vacio")
			#breakpoint
			for i in range(Rooms.size()-2,0,-1):
				if !Rooms[i].Conections.is_empty():
					dir = Rooms[i].Conections.pick_random()
					RoomPos = Rooms[i].Position
					LastRoom= Rooms[i]
					print("Arreglaoo")
					break
		else:
			dir = Rooms[n].Conections.pick_random()
		LastRoom.ConectedRooms.append(RoomToGenerate)
		LastRoom.ConectionDir.append(dir)
		Rooms[n].Conections.erase(dir)
		RoomToGenerate.Position = RoomPos +dir

		RoomToGenerate.Type = RoomToGenerate.Types.pick_random()

		for rumi in Conections:
			if (RoomToGenerate.Position.x + rumi.x <=4 and RoomToGenerate.Position.x + rumi.x >=0 and \
			RoomToGenerate.Position.y + rumi.y <= 4 and RoomToGenerate.Position.y + rumi.y >=0 and !(RoomsPosition.has(RoomToGenerate.Position + rumi))):
			
				RoomToGenerate.Conections.append(rumi)
		
		RoomsPosition.append(RoomToGenerate.Position)
		Rooms.append(RoomToGenerate)
	
	var ExitRoom = DungeonType.new()
	ExitRoom.Type="Exit"
	ExitRoom.Size = Vector2i.ONE * 4
	dir = Rooms[Rooms.size()-1].Conections.pick_random()
	ExitRoom.Position = RoomsPosition[RoomsPosition.size()-1] +dir
	Rooms[Rooms.size()-1].ConectionDir.append(dir)
	Rooms.append(ExitRoom)
	RoomsPosition.append(ExitRoom)
	
	for n in Rooms.size():
		
		var CreateRoomPos = ((Rooms[n].Position + Vector2i(1,1) )) * Vector2i(53,53) -Vector2i(22,22)
		
		Rooms[n].position = CreateRoomPos * 16
		Rooms[n].position += 16*Vector2(.5,.5)
		
		add_child(Rooms[n])
		
		var NextRoomPos
		if n != Rooms.size()-1:
			NextRoomPos = ((Rooms[n+1].Position + Vector2i(1,1) )) * Vector2i(53,53) -Vector2i(22,22)
		
		if !Rooms[n].ConectionDir.is_empty() and n != Rooms.size()-1:
			#region Conections 
			for roms in Rooms[n].ConectionDir:
				
				if roms == Vector2i.DOWN:
					for j in range(CreateRoomPos.x-2,CreateRoomPos.x+3):
						for k in range(CreateRoomPos.y,NextRoomPos.y):
							if j == CreateRoomPos.x-2 or j == CreateRoomPos.x+2:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(3,5))
							else:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(4,5))
		
				elif roms == Vector2i.UP:
					for j in range(CreateRoomPos.x-2,CreateRoomPos.x+3):
						for k in range(NextRoomPos.y,CreateRoomPos.y):
							if j == CreateRoomPos.x-2 or j == CreateRoomPos.x+2:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(3,5))
							else:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(4,5))
		
				elif roms == Vector2i.RIGHT:
					for j in range(CreateRoomPos.x,NextRoomPos.x):
						for k in range(CreateRoomPos.y-2,CreateRoomPos.y+3):
							if k == CreateRoomPos.y-2 or k == CreateRoomPos.y+2:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(3,5))
							else:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(4,5))
		
				elif roms == Vector2i.LEFT:
					for j in range(NextRoomPos.x,CreateRoomPos.x):
						for k in range(CreateRoomPos.y-2,CreateRoomPos.y+3):
							if k == CreateRoomPos.y-2 or k == CreateRoomPos.y+2:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(3,5))
							else:
								DungeonTileMap.set_cell(Vector2i(j,k),1,Vector2i(4,5))
			#endregion
			#region Rooms
		for a in 2:
			for x in range( (CreateRoomPos.x - (Rooms[n].Size.x)),(CreateRoomPos.x + (Rooms[n].Size.x))+1) :
				for z in range( CreateRoomPos.y - (Rooms[n].Size.y),CreateRoomPos.y + (Rooms[n].Size.y)+1 ):
					if a ==0:
						if x == (CreateRoomPos.x - (Rooms[n].Size.x)):
							DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(0,2))
							if (Rooms[n].ConectionDir.has(Vector2i.LEFT) or Rooms[n-1].ConectionDir.has(Vector2i.RIGHT)) and ((CreateRoomPos.y - 2)<=z and (CreateRoomPos.y + 2)>=z):
								if z == CreateRoomPos.y-2 or z == CreateRoomPos.y+2:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(3,5))
								else:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(4,5))
						
						elif x == (CreateRoomPos.x + (Rooms[n].Size.x)):
							DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(7,2))
							if (Rooms[n].ConectionDir.has(Vector2i.RIGHT) or Rooms[n-1].ConectionDir.has(Vector2i.LEFT)) and ((CreateRoomPos.y - 2)<=z and (CreateRoomPos.y + 2)>=z):
								if z == CreateRoomPos.y-2 or z == CreateRoomPos.y+2:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(3,5))
								else:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(4,5))
							
						elif z == CreateRoomPos.y - (Rooms[n].Size.y):
							DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(2,0))
							if (Rooms[n].ConectionDir.has(Vector2i.UP) or Rooms[n-1].ConectionDir.has(Vector2i.DOWN)) and ((CreateRoomPos.x - 2)<=x and (CreateRoomPos.x + 2)>=x):
								if x == CreateRoomPos.x-2 or x == CreateRoomPos.x+2:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(3,5))
								else:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(4,5))
								
							
						elif z == CreateRoomPos.y + (Rooms[n].Size.y):
							DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(2,7))
							if (Rooms[n].ConectionDir.has(Vector2i.DOWN) or Rooms[n-1].ConectionDir.has(Vector2i.UP)) and ((CreateRoomPos.x - 2)<=x and (CreateRoomPos.x + 2)>=x):
								if x == CreateRoomPos.x-2 or x == CreateRoomPos.x+2:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(3,5))
								else:
									DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(4,5))
							
						else:
							#if randi_range(0,200)<3 and Rooms[n].Type == "Dungeon":
								#DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(3,5))
								#DungeonTileMap.set_cell(Vector2i(x+1,z),1,Vector2i(3,5))
								#DungeonTileMap.set_cell(Vector2i(x-1,z),1,Vector2i(3,5))
								#DungeonTileMap.set_cell(Vector2i(x,z+1),1,Vector2i(3,5))
								#DungeonTileMap.set_cell(Vector2i(x,z-1),1,Vector2i(3,5))
							#else:
								DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(1,1))
								#if randi_range(0,50) <10 and Rooms[n].Type =="Dungeon":
									#const BOX = preload("uid://6wgauj1psutr")
									#var caja = BOX.instantiate()
									#caja.position = DungeonTileMap.map_to_local(((CreateRoomPos+Vector2i(x,z) )) * Vector2i(53,53) -Vector2i(22,22))
									#add_child(caja)
					#else:
						#if randi_range(0,300)<3 and Rooms[n].Type == "Dungeon":
							#DungeonTileMap.set_cell(Vector2i(x,z),1,Vector2i(0,2))
							#DungeonTileMap.set_cell(Vector2i(x+1,z),1,Vector2i(0,2))
							#DungeonTileMap.set_cell(Vector2i(x-1,z),1,Vector2i(0,2))
							#DungeonTileMap.set_cell(Vector2i(x,z+1),1,Vector2i(0,2))
							#DungeonTileMap.set_cell(Vector2i(x,z-1),1,Vector2i(0,2))
			
			#endregion
			
			
			
		print(Rooms[n].Type)
		DungeonTileMap.set_cell(CreateRoomPos,1,Vector2i(3,2))
		
	print(DungeonTileMap.map_to_local(((Rooms[0].Position + Vector2i(1,1) )) * Vector2i(53,53) -Vector2i(22,22)) ) 
	player.position = DungeonTileMap.map_to_local(((Rooms[0].Position + Vector2i(1,1) )) * Vector2i(53,53) -Vector2i(22,22)) 
#endregion
