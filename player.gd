extends CharacterBody3D


const SPEED = 5.0



func _physics_process(delta: float) -> void:
	var velocity = Vector3.ZERO
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	
	
	
	# WASD movement (XZ plane)
	if Input.is_action_just_pressed("move_forward"):
		position += -transform.basis.z * 5.0
		print("forward")
	if Input.is_action_just_pressed("rotate_left") or Input.is_action_just_pressed("rotate_right"):
		self.rotate_y(PI/2.0 * Input.get_axis("rotate_left", "rotate_right"))
	#if Input.is_action_just_pressed("move_left") or Input.is_action_just_pressed("move_right"):
		#position += Input.get_axis("move_left", "move_right")

	if velocity != Vector3.ZERO:
		velocity = velocity.normalized()

	#var speed = move_speed

	#global_position += velocity * speed * delta
