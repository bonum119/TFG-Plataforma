extends Area2D

@export var impulso_salto: float = 400.0
var jugador_dentro: CharacterBody2D = null
var usado: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		jugador_dentro = body
		usado = false

func _on_body_exited(body: Node2D) -> void:
	if body == jugador_dentro:
		jugador_dentro = null

func _physics_process(_delta: float) -> void:
	if jugador_dentro != null and not usado:
		if Input.is_action_just_pressed("ui_accept"):
			jugador_dentro.velocity.y = -impulso_salto
			usado = true
