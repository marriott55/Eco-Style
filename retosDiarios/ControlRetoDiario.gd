extends Node2D

func _process(delta):
		if not $efx_giro.playing:
			$efx_giro.stream = load("res://retosDiarios/giro.wav")
			$efx_giro.play()

func _on_Timer_timeout():	
	TransitionLayer.change_scene("res://retosDiarios/ShowRetoDiario.tscn")
