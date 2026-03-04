extends Timer

onready var sound = get_tree().get_nodes_in_group("burbujas")[0]

func _on_CtrlBurbujas_timeout():
	sound.play()
	
