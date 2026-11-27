extends Bullets
var dir
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dir = (get_global_mouse_position() - global_position).normalized()
	#pass
	look_at(get_global_mouse_position())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += SPEED * dir
	

func BulletImpact(body: Node2D) -> void:
	super.BulletImpact(body)
	#print(body)


func BulletDeath() -> void:
	queue_free()
