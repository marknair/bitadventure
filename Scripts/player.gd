extends CharacterBody2D
@onready var animations = $AnimatedSprite2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const FRICTION = 100

var jump_count = 0
var is_wall_sliding = false



func _physics_process(delta: float) -> void:
	# Apply gravity if the player is not on the floor
	apply_gravity(delta)
	
	# Check for jump input and apply the jump force
	handle_jump()
	
	# Handle left and right movement input
	handle_movement(delta)
	
	double_jump()
	
	#Slide down the wall
	wall_slide(delta)
	
	#Animations
	animate()
	
	# Move the character and handle the collisons with the environment
	move_and_slide()
	
# This function adds gravity to the player's velocity
func apply_gravity(delta):
	# Only apply gravity if the player is in the air
	if not is_on_floor():
		velocity += get_gravity() * delta
		
# This function makes the player jump when the jump key gets pressed.
func handle_jump():
	# Reset the jump count if the player is on the floor
	if is_on_floor():
		jump_count = 0
	
	# Only allow jumping if the player is on the ground (the first jump)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_count += 1
		
	# Double jump in the air
	elif Input.is_action_just_pressed("ui_accept") and jump_count < 2:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

# This function handles horizontal movement input
func handle_movement(delta):
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
func double_jump():
	#Handle the double jump
	if Input.is_action_just_pressed("ui_accept") and !is_on_floor() and jump_count < 2:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

func wall_slide(delta):
	if is_on_wall() and !is_on_floor():
		if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right"):
			is_wall_sliding = true
		else:
			is_wall_sliding = false
	else:
		is_wall_sliding = false
	if is_wall_sliding:
		velocity.y = min(velocity.y, FRICTION)
	
	# Handle animations
func animate():
	# Stationary Player
	if velocity.x and velocity.y == 0:
		animations.play("idle")
		
	# Player moves right
	elif velocity.x >= 0 and velocity.y == 0:
		animations.play("run")
		animations.flip_h = false
		
	# Player moves left
	elif velocity.x <= 0 and velocity.y == 0:
		animations.play("run")
		animations.flip_h = true
		
	# Player is falling
	elif velocity.y > 0 and !is_wall_sliding:
		animations.play("fall")
		
	# Player's first jump
	elif velocity.y < 0 and jump_count == 0:
		animations.play("jump")
		
	# Player's double-jump
	elif !is_on_floor() and jump_count > 1 and !is_wall_sliding:
		animations.play("double_jump")
	
	# Player is sliding on the left wall
	elif is_wall_sliding and Input.is_action_pressed("ui_left"):
		animations.flip_h = true
		animations.play("wall_slide")
		
	# Player is sliding on the right wall
	elif is_wall_sliding and Input.is_action_pressed("ui_right"):
		animations.flip_h = false
		animations.play("wall_slide")
		
	
	
	
	
	
	
	
	
	

	
