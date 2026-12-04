extends Label

@onready var autoload : Autoload = get_node("/root/Autoload")
func _ready() -> void:
	modulate.a = 0
	add_theme_color_override("font_color", Color(0.0, 0.649, 0.834, 1.0))
	add_theme_font_size_override("font_size", 64)
	if autoload.current_level == 2:
		show()
		text = "Level 2"
		$AnimationPlayer.play("fade in")
		await $AnimationPlayer.animation_finished
		await get_tree().create_timer(1).timeout
	elif autoload.current_level == 3:
		show()
		text = "Level 3"
		position.y += 20
		$AnimationPlayer.play("fade in")
		await $AnimationPlayer.animation_finished
		await get_tree().create_timer(1).timeout
		position.y -= 20
	if autoload.current_state != autoload.State.GAME_END:
			hide()
	add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
	add_theme_font_size_override("font_size", 48)
func _on_ball_game_over() -> void:
	show()
	text = "Game Over"
	get_tree().paused = true
	$AnimationPlayer.play("fade in")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(3).timeout
	hide()
	get_tree().paused = false
	get_tree().reload_current_scene()
	autoload.current_state = autoload.State.NOT_STARTED
	autoload.score = autoload.saved_score
	hide()
func _on_score_game_end() -> void:
	autoload.current_state = autoload.State.GAME_END
	show()
	
	$GameEnd.play()
	
	var score : Label = get_node("../Score")
	score.hide()
	get_tree().paused = true
	text = "You did it <3 :) \nAccumulative Score %s" % autoload.score
	
	$AnimationPlayer.play("fade in")
	await $AnimationPlayer.animation_finished
