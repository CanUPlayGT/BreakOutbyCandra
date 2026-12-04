extends Node


signal game_win
var bricks_array : Array[Brick]

var grid : Array
@onready var autoload : Autoload = get_node("/root/Autoload")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var brick_scene : PackedScene = load("res://brick.tscn")

	match autoload.current_level:
		1:
			grid = autoload.level1_grid
		2:
			grid = autoload.level2_grid
		3:
			grid = autoload.level3_grid

	var columns : int = 7
	var spacing : Vector2 = Vector2(50, 50)
	
	for i in range(grid.size()):
		var br : Brick 
		match grid[i]:
			0:
				continue
			1:
				br = brick_scene.instantiate()
			2: 
				br = brick_scene.instantiate()
				br.hp = 3
		
		bricks_array.append(br) 
		add_child(br)
		
		var col = i % columns
		@warning_ignore("integer_division")
		var row = i / columns
		
		br.position = Vector2(
			spacing.x + col * (br.get_brick_size().x + spacing.x),
			spacing.y + row * (br.get_brick_size().y + spacing.y)
		)
 


func _on_ball_brick_hit(brick : Variant, _hit_streak : int) -> void:
	brick.hp -= 1
	if brick.hp <= 0:
		bricks_array.erase(brick)
		brick.queue_free()
	else:
		brick.modulate.b -= 40
		brick.modulate.g -= 40
	if bricks_array.is_empty():
		game_win.emit()
		$GameWin.play()
		autoload.current_state = autoload.State.GAME_WIN
		
