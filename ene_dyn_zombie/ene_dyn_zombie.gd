extends CharacterBody2D

@onready var gravity: int = ProjectSettings.get("physics/2d/default_gravity")
@export var speed = 50

# Variable para indicar si vamos hacia delante (1) o atrás (-1)
var sentido = 1

func _ready() -> void:
	$ani_ene_dyn.play("default")

func _on_ene_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugadores"):
		call_deferred("_reload_scene")

func _reload_scene() -> void:
	get_tree().reload_current_scene()

# Lógica de física
func _physics_process(delta: float) -> void:
	# Aplica la gravedad
	velocity.y += gravity * delta

	# Cambia de dirección si choca con una pared
	if is_on_wall():
		sentido = -sentido

	# Movimiento hacia la derecha
	if sentido == 1:
		if $ene_area/detector_derecha.is_colliding():
			velocity.x = speed
			$ani_ene_dyn.flip_h = false
		else:
			sentido = -1

	# Movimiento hacia la izquierda
	elif sentido == -1:
		if $ene_area/detector_izquierda.is_colliding():
			velocity.x = -speed
			$ani_ene_dyn.flip_h = true
		else:
			sentido = 1

	# Aplica el movimiento
	move_and_slide()
	
