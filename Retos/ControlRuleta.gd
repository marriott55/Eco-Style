extends Node

var speed = 30

var velocity = Vector2()

func _process(delta):
	$ruleta.rotation += speed * delta
