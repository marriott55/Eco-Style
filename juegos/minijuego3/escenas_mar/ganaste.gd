extends Node2D

var clic = preload("res://EfectosDeSonido/Click.wav")

func _ready():
	SonidosEfx.stream = clic


func _on_btnMenu_pressed():
	SonidosEfx.play()
	get_tree().paused = false
	TransitionLayer.change_scene("res://Escenas/pantallaDeJuegos.tscn")
	
func _on_btnSiguiente_pressed():
	SonidosEfx.play()

func _on_btnSiguiente2_pressed():
	SonidosEfx.play()
	get_tree().paused = false
	ControlPuntosHandler.puntosMar = 0
	ControlPuntosHandler.damageMar = 0
	ControlPuntosHandler.updateLevelMar() #Aumentamos el nivel
	if ControlPuntosHandler.levelMar > 3:
		TransitionLayer.change_scene("res://juegos/minijuego3/escenas_mar/Completo.tscn")
	else:
		get_tree().reload_current_scene()
