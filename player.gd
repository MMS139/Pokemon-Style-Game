extends CharacterBody2D

const tile_size = 64 # The size of the tiles in the tile map in px
var moving = false # Detects if the player is moving
var input_dir # Input direction

func _physics_process(delta: float) -> void:
	input_dir = Vector2.ZERO # The player can move on 2 axes
	if Input.is_action_just_pressed("down"): # When a 'down' input is pressed:
		input_dir = Vector2(0, 1) # Make the player's movement direction downwards
		move()
	if Input.is_action_just_pressed("up"):
		input_dir = Vector2(0, -1) # Vector2 has 2 parameters, the x (left-right) value and y (up-down) value
		move()
	if Input.is_action_just_pressed("right"):
		input_dir = Vector2(1, 0) # Positive values move right/down, negative values move left/up
		move()
	if Input.is_action_just_pressed("left"):
		input_dir = Vector2(-1, 0)
		move()
	velocity = input_dir * 20000 * delta # movement direction x movement speed x sec since last frame

func move():
	if input_dir:
		if moving == false: # Only move if the player is still
			moving = true # This ensures the player stays centred to a tile
			var tween = create_tween() # Tweens are smooth animations
			tween.tween_property(self, "position", position + input_dir*tile_size, 0.15)
			tween.tween_callback(move_false)

func move_false():
	moving = false
