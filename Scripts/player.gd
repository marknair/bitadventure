extends CharacterBody2D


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
	
	
	
	
	
	
	
	
	
	
	

	
