extends Label

var autoload : Autoload
func _ready() -> void:
	autoload = get_node("/root/Autoload")
	text = "Score %s" % autoload.score
	
const brickvalue = 10

signal game_end

func _on_ball_brick_hit(_brick: Brick, hit_streak: int) -> void:
	if _brick.hp == 3:
		autoload.score += (brickvalue * 3) * hit_streak
	else:
		autoload.score += brickvalue * hit_streak
		
	text = "Score %s" % autoload.score


func _on_bricks_generator_game_win() -> void:
	autoload.current_level += 1
	if autoload.current_level >= 4:
		game_end.emit.call_deferred()
	else:
		autoload.saved_score = autoload.score
		get_tree().paused = true
		var tween = create_tween()
		tween.set_trans(Tween.TRANS_LINEAR)
		tween.set_ease(Tween.EASE_IN)
		var initial_pos = position
		tween.tween_property(self, "position", Vector2(550, 305), 1.5)
		await get_tree().create_timer(2).timeout
		tween = create_tween()
		tween.set_trans(Tween.TRANS_QUART)
		tween.tween_property(self, "position", initial_pos, 1.5)
		await tween.finished
		autoload.current_state = autoload.State.NOT_STARTED
		
		get_tree().paused = false
		
		get_tree().reload_current_scene()
		
