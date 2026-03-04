extends Node
#extends Position2D

export (PackedScene) var hacha

var TIME_MAX = 50

onready var winScreen = preload("res://juegos/minijuego2/escenas/ganasteLenador.tscn").instance()
onready var loseScreen = preload("res://juegos/minijuego2/escenas/perdisteLenador.tscn").instance()

# Called when the node enters the scene tree for the first time.
#func _ready():
	#print("click1")
	#get_node("MundoLenador").get_node("tiempo").text = str(TIME_MAX)

func _on_arbol_body_shape_entered(body_id, body, body_shape, local_shape):
	if body.is_in_group("amenaza"):
		ControlPuntosHandler.updateLiveArbol(10)
		if(ControlPuntosHandler.vidaArbol >= ControlPuntosHandler.MAX_DAMAGE_ARBOL):
			get_tree().paused = true
			get_tree().get_nodes_in_group("Main")[0].add_child(loseScreen)
		body.queue_free()

func _on_Timer_timeout():
	TIME_MAX -= 1
	get_node("tiempo").text = str(TIME_MAX)
	if TIME_MAX == 0:
		get_tree().paused = true
		get_tree().get_nodes_in_group("Main")[0].add_child(winScreen)



func _on_TouchScreenButton_pressed():
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
