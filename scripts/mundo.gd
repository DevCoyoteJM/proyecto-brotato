extends Node2D

@export var escena_enemigo: PackedScene
@export var radio_aparicion: float = 750.0

@onready var jugador: Node2D = $Jugador

func _ready() -> void:
	$TimerEnemigos.timeout.connect(_generar_enemigo)

func _generar_enemigo() -> void:
	if not escena_enemigo or not jugador:
		return
		
	var nuevo_enemigo := escena_enemigo.instantiate()
	
	# Elige un ángulo al azar en 360 grados alrededor del jugador
	var angulo_aleatorio := randf() * TAU
	var direccion := Vector2.RIGHT.rotated(angulo_aleatorio)
	
	# Coloca al enemigo fuera del borde visible de la cámara
	nuevo_enemigo.global_position = jugador.global_position + (direccion * radio_aparicion)
	add_child(nuevo_enemigo)
