extends Node

var clic = preload("res://EfectosDeSonido/Click.wav")



func _on_configuracion_pressed():
	SonidosEfx.stream = clic
	SonidosEfx.play()
	
func _on_regresar_pressed():
	SonidosEfx.stream = clic
	SonidosEfx.play()
	TransitionLayer.change_scene("res://Escenas/Main.tscn")

func _on_comenzarLenador_pressed():
	SonidosEfx.stream = clic
	SonidosEfx.play()
	#("res://juegos/minijuego2/escenas/minijuego2.tscn")
	TransitionLayer.change_scene("res://juegos/minijuego2/escenas/minijuego2.tscn")
	#print("click")
	
func _on_comenzar2_pressed():
	SonidosEfx.stream = clic
	SonidosEfx.play()
	TransitionLayer.change_scene("res://juegos/minijuego3/escenas_mar/minijuego3.tscn")

func _on_comenzar3_pressed():
	SonidosEfx.stream = clic
	SonidosEfx.play()
	TransitionLayer.change_scene("res://juegos/memorama/scenes/level.tscn")
