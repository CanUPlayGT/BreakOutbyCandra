extends CharacterBody2D

const speed : int = 800
var direction : Vector2 = Vector2.ZERO

signal game_over
signal brick_hit(brick : Brick, hit_streak : int)

var autoload : Autoload
var is_launched := false
var hit_streak : int = 0
		
func _ready() -> void:
	autoload = get_node("/root/Autoload")
	
func _unhandled_input(_event: InputEvent) -> void:
	if autoload.current_state == autoload.State.NOT_STARTED:
		if _event is InputEventScreenTouch:
			if _event.is_released():
				autoload.current_state = autoload.State.PLAYING
				direction = Vector2.UP
		elif Input.is_action_just_pressed("launch"):
			autoload.current_state = autoload.State.PLAYING
			direction = Vector2.UP
func _physics_process(delta: float) -> void:
	
	match autoload.current_state:
		autoload.State.NOT_STARTED:
			var player : Player = get_node("../Player")
			position.x = player.position.x
		autoload.State.PLAYING:
			velocity = direction * speed
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var hit_object = collision.get_collider()
		if hit_object is Player:
			hit_streak = 0
			#print("hit...")
			var offset : float = (global_position.x - hit_object.global_position.x) / (hit_object.get_size().x * 0.5)
			offset = clampf(offset, -1, 1)
			
			velocity = Vector2(offset, -1).normalized() * speed
		if hit_object.is_in_group("game_over"):
			game_over.emit()
			$GameOver.play()
		if hit_object is Brick:
			hit_streak += 1
			$HitSound.play()
			brick_hit.emit(hit_object, hit_streak)
			
		direction = velocity.normalized()
