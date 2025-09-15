extends CharacterBody3D

@export var speed = 20

@export var fall_acceleration = 75

@export var jump_impulse = 30

var jump_count = 0;

var target_velocity = Vector3.ZERO

func _physics_process(delta):
	var direction = Vector3.ZERO
	
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		$Pivot.basis = Basis.looking_at(direction)
		
	if Input.is_action_just_pressed("jump") and jump_count < 1:
		target_velocity.y = 20
		jump_count += 1
		
		
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	
	if is_on_floor():
		jump_count = 0
		
		
	
	if not is_on_floor(): 
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
		
	velocity = target_velocity
	move_and_slide()	
		
	
