extends Panel


func _on_btnPlay_pressed():
	get_parent().get_node("MundoLenador").get_tree().paused = false
	hide()
