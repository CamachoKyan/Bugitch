extends Node

var Player

var Level =1

var World =1 

var CurrentLvlMap

var Coins = 0

var UI

#region Save & Load System
const FilePath = "user://Save.json"

var Data:Dictionary

var GameData:Dictionary ={
	BestScore=int(0),
	BestTime=int(0),
	Gems = 0,
	Skins={
		Pollo_0={
			buyed=true,
			price=0
		},
		Pollo_1={
			buyed=false,
			price=50
		},
		Pollo_2={
			buyed=false,
			price=100
		},
		Pollo_3={
			buyed=false,
			price=200
		}
	},
	Tiles={
		Pilar_0={
			buyed=true,
			price=0
		},
		Pilar_1={
			buyed=false,
			price=50
		},
		Pilar_2={
			buyed=false,
			price=100
		},
		Pilar_3={
			buyed=false,
			price=200
		}
	},
	ActualSkin = "Pollo_0",
	ActualTile = "Pilar_0",
	Audio = {
		Master=1,
		Music=1,
		SFX=1
	}
}

func Save():#Función para guardar los datos del jugador
	var File = FileAccess.open(FilePath, FileAccess.WRITE)#Crear archivo de guardado de Datos
	File.store_string(JSON.stringify(GameData))#Formatear Archivo Dictionary en JSON y Guardarlo
	File.close()
 
func Load():
	if FileAccess.file_exists(FilePath):#Verifica si el archivo existe, sino, se cargan los valores por defecto
		var File = FileAccess.open(FilePath, FileAccess.READ)#Leer Datos del archivo de guardado
		Data = JSON.parse_string(File.get_as_text())#Guardar los datos en una variable despues de ser recuperados del archivo de guardado en formato JSON
		GameData = Data.duplicate()#Asignar Datos Globales a partir de 
		
		for i in Data:#Reasignar datos 
			if GameData.has(i):
				GameData[i] = Data[i]
		File.close()#Cerrar archivo
#endregion

func _ready() -> void:
	Load()#Cargar Datos del juego al iniciarlo
