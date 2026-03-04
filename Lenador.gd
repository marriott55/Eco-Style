extends Node

var TIME_MAX = 50

export (PackedScene) var hacha

onready var winScreen = preload("res://juegos/minijuego2/escenas/ganasteLenador.tscn").instance()
onready var loseScreen = preload("res://juegos/minijuego2/escenas/perdisteLenador.tscn").instance()


func _ready():
	print("click1")

func _on_arbol_body_shape_entered(body_id, body, body_shape, local_shape):
	if body.is_in_group("amenaza"):
		ControlPuntosHandler.updateLiveArbol(10)
		if(ControlPuntosHandler.vidaArbol >= ControlPuntosHandler.MAX_DAMAGE_ARBOL):
			get_tree().paused = true
			get_tree().get_nodes_in_group("main")[0].add_child(loseScreen)
		body.queue_free()


func _on_Timer_timeout():
	TIME_MAX -= 1
	get_node("tiempo").text = str(TIME_MAX)
	if TIME_MAX == 0:
		get_tree().paused = true
		get_tree().get_nodes_in_group("main")[0].add_child(winScreen)
