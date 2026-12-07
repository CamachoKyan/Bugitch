extends CanvasLayer
@export var animation_player: AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("BootSplash")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func AnimationFinished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://Game/Scenes/UI/Menu/Menu.tscn")
