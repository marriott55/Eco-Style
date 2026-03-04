extends Panel


func _on_btnPlay_pressed():
	get_parent().get_node("MundoLenador").get_tree().paused = false
	hide()

func _on_btnSalir_pressed():
	get_parent().get_node("MundoLenador").get_tree().paused = false
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
