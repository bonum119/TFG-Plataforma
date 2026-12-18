extends CharacterBody2D

# Movimiento horizontal
@export var velocidad: float = 250.0
@export var aceleracion: float = 1200.0
@export var friccion: float = 1500.0

# Salto y gravedad
@export var fuerza_salto: float = 300.0
@export var gravedad: float = 980.0

func _physics_process(delta: float) -> void:
	movimiento(delta)
	aplicar_gravedad(delta)
	saltar()
	move_and_slide()

func movimiento(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	if direction != 0.0:
		velocity.x = move_toward(velocity.x, direction * velocidad, aceleracion * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, friccion * delta)

func aplicar_gravedad(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravedad * delta

func saltar() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -fuerza_salto
