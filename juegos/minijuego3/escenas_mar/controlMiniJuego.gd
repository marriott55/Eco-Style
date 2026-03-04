extends Node2D


func _ready():
	get_tree().get_nodes_in_group("level_info")[0].text = "Nivel " + str(ControlPuntosHandler.levelMar)

func _on_btnPause_pressed():
	$Mundo.pause_mode = Node.PAUSE_MODE_INHERIT
	$Mundo.get_tree().set_deferred("paused", true)
	$Pausa.show()

func _on_btnHelp_pressed():
	$Mundo.pause_mode = Node.PAUSE_MODE_INHERIT	
	$Mundo.get_tree().set_deferred("paused", true)
	$Ayuda.show()
