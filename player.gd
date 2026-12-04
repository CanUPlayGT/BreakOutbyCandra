extends StaticBody2D
class_name Player

const SPEED = 1000
var velocity : Vector2
var initial_position : Vector2

@onready var autoload : Autoload = get_node("/root/Autoload")
func get_size():
	return $Bar.texture.get_size() * $Bar.scale
func _ready() -> void:
	initial_position = position
	print(get_size())
	match autoload.current_level:
		2:
			$Bar.scale *= 0.8
			$CollisionShape2D.scale *= 0.8
		3:
			$Bar.scale *= 0.5
			$CollisionShape2D.scale *= 0.5
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		position.x = lerp(position.x, event.position.x, 0.25) 
func _physics_process(_delta: float) -> void:
	
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if position.y != initial_position.y:
		position.y = initial_position.y
	position += velocity * _delta
	position.x = clampf(position.x, get_size().x/4, get_viewport_rect().size.x - get_size().x/4)
	
