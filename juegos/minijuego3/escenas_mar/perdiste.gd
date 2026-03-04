extends Node2D

var clic = preload("res://EfectosDeSonido/Click.wav")

func _ready():
	SonidosEfx.stream = clic

func _on_btnMenu_pressed():
	SonidosEfx.play()
	get_tree().paused = false
	#SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	#SonidosEfx.play()
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
	

func _on_btnReintentar_pressed():
	get_tree().paused = false
	#SonidosEfx.stream = load("res://EfectosDeSonido/Click.wav")
	SonidosEfx.play()
	ControlPuntosHandler.levelMar = 1 #Reiniciamos al nivel 1
	get_tree().reload_current_scene()
	
