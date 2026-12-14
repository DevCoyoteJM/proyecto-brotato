extends CharacterBody2D

@export var velocidad: float = 150.0
var objetivo: Node2D = null

func _ready() -> void:
	# Busca automáticamente al nodo que está en el grupo "jugador"
	objetivo = get_tree().get_first_node_in_group("jugador")

func _physics_process(_delta: float) -> void:
	if objetivo:
		# Calcula la dirección hacia el jugador y avanza
		var direccion := global_position.direction_to(objetivo.global_position)
		velocity = direccion * velocidad
		move_and_slide()
