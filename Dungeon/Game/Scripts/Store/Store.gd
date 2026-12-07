extends Node2D


# Called when the node enters the scene tree for the first time.
const GUN = preload("uid://bwl7pljod6fec")
const SWORD = preload("uid://c67xjasut5ua2")

var ToSell=[GUN,SWORD]

@export var item_1: Marker2D
@export var item_2: Marker2D
@export var item_3: Marker2D

@export var p_1: StaticBody2D
@export var p_2: StaticBody2D
@export var p_3: StaticBody2D


var Item1
var Item2
var Item3

var ItemToBuy
var ItemP 

func _ready() -> void:
	Item1=ToSell.pick_random().instantiate()
	Item1.price = Global.Level * 1.3
	Item1.Damage = Global.Level * randi_range(10,30)* 1.3
	item_1.add_child(Item1)
	
	Item2=ToSell.pick_random().instantiate()
	Item2.price = Global.Level * 1.3
	Item2.Damage = Global.Level * randi_range(10,30)* 1.3
	item_2.add_child(Item2)
	
	Item3=ToSell.pick_random().instantiate()
	Item3.price = Global.Level * 1.3
	Item3.Damage = Global.Level * randi_range(10,30)* 1.3
	item_3.add_child(Item3)


func ToShow(i):
	match i.name:
		"P1":
			Global.UI.ShowTT(Item1.price,Item1.Damage)
			ItemToBuy=Item1
		"P2":
			Global.UI.ShowTT(Item2.price,Item2.Damage)
			ItemToBuy=Item2
		"P3":
			Global.UI.ShowTT(Item3.price,Item3.Damage)
			ItemToBuy=Item3

func Buy(i):
	match i.name:
		"P1":
			Global.UI.ShowTT(Item1.price,Item1.Damage)
			ItemToBuy=Item1
		"P2":
			Global.UI.ShowTT(Item2.price,Item2.Damage)
			ItemToBuy=Item2
		"P3":
			Global.UI.ShowTT(Item3.price,Item3.Damage)
			ItemToBuy=Item3
	ItemP=ItemToBuy.get_parent()
	ItemToBuy.get_parent().remove_child(ItemToBuy)
	ItemToBuy.IsInInventory=true
	if Global.Player.Inventory.size()==2:
		Global.Player.WeaponSprite.remove_child(Global.Player.Inventory[1])
		Global.Player.Inventory[1].global_position = Global.Player.global_position
		Global.CurrentLvlMap.add_child(Global.Player.Inventory[1])
		Global.Player.Inventory[1].IsInInventory=false
		Global.Player.Inventory.erase(Global.Player.Inventory[1])
		Global.Player.Inventory.append(ItemToBuy)
		Global.Player.Hand=1
		Global.Player.WeaponSprite.add_child(ItemToBuy)
		
	else:
		if Global.Player.Inventory.is_empty():
			Global.Player.Hand=0
		else:
			Global.Player.Hand=1
			
			
		Global.Player.Inventory.append(ItemToBuy)
		Global.Player.WeaponSprite.add_child(ItemToBuy)
		
	ItemToBuy.global_position = Global.Player.WeaponSprite.global_position
	ItemToBuy.IsInInventory=true
	
	ItemP.get_parent().queue_free()
	

func _process(delta: float) -> void:
	pass
