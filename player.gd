extends CharacterBody3D
@export var speed = 14
@export var fall_acceleration = 75
var target_velocity = Vector3.ZERO
func _physics_process(delta):
	var direction = Vector3.ZERO
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	# Es importante recordar que estamos en 3D, por lo que el suelo pasa a ser XZ
	# Y sigue siendo verticalidad
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	# Normalizacion de distancias
	# Presionar direcciones que no se invaliden causa que el vector de direction sea mas grande
	# Este trozo de codigo regula esta inconsistencia
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Aqui llamamos a pivot, para decirle que mire hacia donde el jugador se mueve
		$pivot.basis = Basis.looking_at(direction)
		
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	if not is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	velocity = target_velocity
	move_and_slide()
