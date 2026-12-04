extends StaticBody2D
class_name Brick

@export var hp : int = 1

func get_brick_size() -> Vector2:
	return $Sprite2D.texture.get_size() * $Sprite2D.scale
