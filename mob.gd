extends CharacterBody3D
signal squashed
@export var min_speed = 10
@export var max_speed = 20

func _physics_process(_delta):
	move_and_slide()
func initialize(start_position, player_position):
	look_at_from_position(start_position, player_position, Vector3.UP)
	rotate_y(randf_range(-PI /4, PI /4))
	var random_speed = randi_range(min_speed, max_speed)
	velocity = Vector3.FORWARD * random_speed
	velocity = velocity.rotated(Vector3.UP,rotation.y)

# Por como funcionan los enemigos, la funcion squash no necesita ser elaborada
# Cuando saltamos sobre un enemigo, se llama a queu_free, eliminandolo
# Segun la libreria en español para la 4.8 el 27/12/2026 existe un metodo mas
# brusco con Object, que elimina el nodo en vez de la instancia, pero
# solo puede usarse en nodos instanciados
func squash():
	squashed.emit()
	queue_free()

func _on_visible_on_screen_enabler_3d_screen_exited():
	queue_free() # Replace with function body.
