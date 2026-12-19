
extends CharacterBody2D

# Movimiento horizontal
@export var velocidad: float = 250.0
@export var aceleracion: float = 1200.0
@export var friccion: float = 1500.0

# Salto y gravedad
@export var fuerza_salto: float = 300.0
@export var gravedad: float = 980.0

# Coyote Time y Jump Buffer
@export var tiempo_coyote: float = 0.15
@export var tiempo_buffer_salto: float = 0.15

var temporizador_coyote: float = 0.0
var temporizador_salto: float = 0.0


func _physics_process(delta: float) -> void:
	movimiento(delta)
	aplicar_gravedad(delta)
	actualizar_temporizadores(delta)
	saltar()

	move_and_slide()


func movimiento(delta: float) -> void:
	var direction := Input.get_axis("left", "right")

	if direction != 0.0:
		velocity.x = move_toward(
			velocity.x,
			direction * velocidad,
			aceleracion * delta
		)
	else:
		velocity.x = move_toward(
			velocity.x,
			0.0,
			friccion * delta
		)


func aplicar_gravedad(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravedad * delta


func actualizar_temporizadores(delta: float) -> void:
	# Coyote Time
	if is_on_floor():
		temporizador_coyote = tiempo_coyote
	else:
		temporizador_coyote = maxf(
			temporizador_coyote - delta,
			0.0
		)

	# Jump Buffer
	if Input.is_action_just_pressed("jump"):
		temporizador_salto = tiempo_buffer_salto
	else:
		temporizador_salto = maxf(
			temporizador_salto - delta,
			0.0
		)


func saltar() -> void:
	if temporizador_coyote > 0.0 and temporizador_salto > 0.0:
		velocity.y = -fuerza_salto

		temporizador_coyote = 0.0
		temporizador_salto = 0.0
