extends KinematicBody2D
var body = Vector2()
var speed = 400

func _physics_process(delta):
	getInput()
	var collision = move_and_collide(body * delta)
	
func getInput():
	body = Vector2()
	if Input.is_action_pressed("ui_right"):
		avanzar(1)
	elif Input.is_action_pressed("ui_left"):
		avanzar(0)
	else:
		idle()
	body = body.normalized()*speed;
	
func avanzar (sentido):
	if sentido == 1:
		body.x += 1
	else:
		body.x -= 1
	$cilantro.animation = "walk"
	$cilantro.flip_h = body.x < 0
	
func idle():
	body.x = 0
	body.y = 0
	$cilantro.animation= "idle"
