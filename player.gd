extends CharacterBody3D
# @export es una caracteristica de Godot que permite agregar una variable a la interfaz para modificarla
# sin necesidad de buscarla en el codigo
@export var speed = 14
@export var fall_acceleration = 75
@export var jump_impulse = 20
@export var bounce_impulse = 16

var target_velocity = Vector3.ZERO
func _physics_process(delta):
	# Este bloque for se itera por cada colision dentro del frame
	for index in range(get_slide_collision_count()):
		print(get_slide_collision_count())
		var collision = get_slide_collision(index)
		if collision.get_collider() == null:
			continue
		if collision.get_collider().is_in_group("mob"):
			var mob = collision.get_collider()
			if Vector3.UP.dot(collision.get_normal()) > 0.1:
				mob.squash()
				target_velocity.y = bounce_impulse
				break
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
	# si el PJ esta en el suelo y se acaba de presionar el boton de salto, el PJ se impulsara hacia arriba
	# con la fuerza de "jump_impulse"
	if is_on_floor() and Input.is_action_just_pressed(" jump"):
		target_velocity.y = jump_impulse
	# Esta parte del codigo cobra sentido solo cuando se agrega el salto
	# básicamente creamos gravedad para que el pj regrese al piso11
	if not is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	velocity = target_velocity
	move_and_slide()
