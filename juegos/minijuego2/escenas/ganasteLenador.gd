extends Node2D




func _on_btnSiguiente2_pressed():
	SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	SonidosEfx.play()
	get_tree().paused = false
	ControlPuntosHandler.vidaArbol = 0
	get_tree().reload_current_scene()


func _on_btnMenu_pressed():
	get_tree().paused = false
	SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	SonidosEfx.play()
	#yield(SonidosEfx,"finished")
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
