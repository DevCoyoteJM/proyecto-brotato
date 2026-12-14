extends Node2D

@export var escena_bala: PackedScene
@export var rango_ataque: float = 500.0

func _ready() -> void:
	# Conecta el temporizador de disparo
	$Timer.timeout.connect(_disparar)

func _disparar() -> void:
	var enemigo_cercano := _buscar_enemigo_mas_cercano()
	if enemigo_cercano and escena_bala:
		var nueva_bala := escena_bala.instantiate()
		nueva_bala.global_position = global_position
		nueva_bala.direccion = global_position.direction_to(enemigo_cercano.global_position)
		# Añade la bala a la escena principal (Mundo) para que no se mueva con el jugador
		get_tree().current_scene.add_child(nueva_bala)

func _buscar_enemigo_mas_cercano() -> Node2D:
	var enemigos := get_tree().get_nodes_in_group("enemigos")
	var mas_cercano: Node2D = null
	var distancia_minima := rango_ataque
	
	for enemigo in enemigos:
		var distancia := global_position.distance_to(enemigo.global_position)
		if distancia < distancia_minima:
			distancia_minima = distancia
			mas_cercano = enemigo
			
	return mas_cercano
