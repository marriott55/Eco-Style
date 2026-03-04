extends Control
# Called when the node enters the scene tree for the first time.

func _on_btnPlay_pressed():
	get_parent().get_node("Mundo").get_tree().paused = false
	hide()

func _on_btnSalir_pressed():
	get_parent().get_node("Mundo").get_tree().paused = false
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
