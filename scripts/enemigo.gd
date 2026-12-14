extends CharacterBody2D

@export var velocidad: float = 150.0
@export var vida: int = 3
var objetivo: Node2D = null

func _ready() -> void:
	objetivo = get_tree().get_first_node_in_group("jugador")

func _physics_process(_delta: float) -> void:
	if objetivo:
		var direccion := global_position.direction_to(objetivo.global_position)
		velocity = direccion * velocidad
		move_and_slide()

func recibir_danio(cantidad: int) -> void:
	vida -= cantidad
	if vida <= 0:
		queue_free() # Elimina al enemigo de la escena
