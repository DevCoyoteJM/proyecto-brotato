extends Area2D

@export var velocidad: float = 600.0
@export var danio: int = 1
var direccion: Vector2 = Vector2.RIGHT

func _ready() -> void:
	# Conecta la detección de choque por código y destruye la bala tras 3 segundos
	body_entered.connect(_al_chocar_con_cuerpo)
	get_tree().create_timer(3.0).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	position += direccion * velocidad * delta

func _al_chocar_con_cuerpo(cuerpo: Node2D) -> void:
	if cuerpo.is_in_group("enemigos"):
		cuerpo.recibir_danio(danio)
		queue_free() # Destruye la bala al impactar
