extends CanvasLayer

func change_scene(path):
	$anim.play("fade")
	yield($anim, "animation_finished")
	get_tree().change_scene(path)
	$anim.play_backwards("fade")
