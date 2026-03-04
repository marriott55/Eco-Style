extends KinematicBody2D
var run = 150
var velocity = Vector2.ZERO
var run_speed = 450
onready var player = get_parent().get_node("arbol")

func _physics_process(delta):
	velocity = Vector2.ZERO
	if player:
		velocity = position.direction_to(player.position) * run_speed
	velocity = move_and_slide(velocity)
	
