extends Node2D

var speedRotation = 5
var run_speed = 100
var velocity = Vector2.ZERO

func _process(delta):
	$hacha.rotation += speedRotation * delta


func _on_amenaza1_input_event(viewport, event, shape_idx):
	if event.is_pressed():
		queue_free()

func _on_amenaza1_pressed():
	print("Click")

