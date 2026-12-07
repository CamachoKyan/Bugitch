extends CanvasLayer

@export var health: ProgressBar
@export var protection: ProgressBar
@export var energy: ProgressBar
@export var h_label: RichTextLabel
@export var p_label: RichTextLabel
@export var e_label: RichTextLabel

@export var level: RichTextLabel
@export var coins: RichTextLabel

@export var tool_tip: RichTextLabel
@export var tool_tip_2: RichTextLabel

var itemprice

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.UI = self
	
func ShowTT(p,d):
	tool_tip.visible=true
	tool_tip_2.visible=true
	tool_tip.text = "Costo: $"+str(p)
	tool_tip_2.text = "Daño: "+str(d)
	itemprice=p
	
func ToHide():
	tool_tip.visible=false
	tool_tip_2.visible=false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health.max_value = Global.Player.MaxHealth
	health.value = Global.Player.Health
	
	protection.max_value = Global.Player.MaxProtection
	protection.value = Global.Player.Protection
	
	energy.max_value = Global.Player.MaxEnergy
	energy.value = Global.Player.Energy
	
	if Global.Player.Energy>=Global.Player.MaxEnergy:
		Global.Player.Energy=Global.Player.MaxEnergy
		
	if Global.Player.Protection>= Global.Player.MaxProtection:
		Global.Player.Protection= Global.Player.MaxProtection
	
	if Global.Player.Protection <= 0:
		Global.Player.Protection= 0
	
	h_label.text = str(int(Global.Player.Health))+"/"+str(Global.Player.MaxHealth)
	p_label.text = str(int(Global.Player.Protection))+"/"+str(Global.Player.MaxProtection)
	e_label.text = str(int(Global.Player.Energy))+"/"+str(Global.Player.MaxEnergy)
	
	level.text = "Nivel "+str(Global.World)+"-"+str(Global.Level)
	coins.text = "Monedas: "+str(Global.Coins)
	
