extends Timer

onready var sound = get_tree().get_nodes_in_group("risa")[0]

	

func _on_CtrlRisa_timeout():
	sound.play()
