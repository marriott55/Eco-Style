extends Node2D




func _on_btnMenu_pressed():
	SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	SonidosEfx.play()
	get_tree().paused = false
	#yield("finished",0.5)
	get_tree().change_scene("res://Escenas/pantallaDeJuegos.tscn")

func _on_btnReintentar_pressed():
	SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	SonidosEfx.play()
	get_tree().paused = false
	ControlPuntosHandler.vidaArbol = 0
	get_tree().reload_current_scene()
