extends Area2D

var velocidad = 400
var movimiento = Vector2()
var touch = false
var P
var L = 20
var limite
var soundDing
var musicFondo = preload("res://juegos/minijuego3/musica/fondoMar.ogg")
onready var winScreen = preload("res://juegos/minijuego3/escenas_mar/ganaste.tscn").instance()
onready var burbujasAsset = load("res://juegos/minijuego3/assets/burbujas.tscn")

func _ready():
	limite = get_viewport_rect().size
	ControlPuntosHandler.damageMar = 0
	ControlPuntosHandler.puntosMar = 0
	MusicaFondoEfx.stream = musicFondo
	MusicaFondoEfx.play()
	
func _input(event):
	if event is InputEventScreenTouch:
		if event.pressed == true:
			touch = true
			P = event.position
		else:
			touch = false

func _process(delta):
	movimiento = Vector2()
	
	if touch:
		$cilantro.animation = "walk"
		if abs(global_position.x - P.x) > L:
			if global_position.x > P.x:
				movimiento.x -= 1
				$cilantro.flip_h = true
			else:
				movimiento.x += 1
				$cilantro.flip_h = false
		if abs(global_position.y - P.y) > L:
			if global_position.y > P.y:
				movimiento.y -= 1
			else:
				movimiento.y += 1
	else:
		$cilantro.animation = "idle"
	if movimiento.length() > 0:
		movimiento = movimiento.normalized() * velocidad 		
	position += movimiento * delta
	limitArea()


func _on_player_body_shape_entered(body_id, body, body_shape, local_shape):
	var puntos = 0	
	spawnBurbujas()
	if body.is_in_group("organica"):
		puntos = 1
	if body.is_in_group("inorganica"):
		puntos = 3
	if not body.is_in_group("piso"):
		body.queue_free()
	ControlPuntosHandler.updateLiveMar(puntos)
	if ControlPuntosHandler.puntosMar >= ControlPuntosHandler.MAX_PUNTOS_MAR:
		get_tree().paused = true
		get_tree().get_nodes_in_group("Main")[0].add_child(winScreen)	
		print("Ganaste")
		

func limitArea():
	var top = get_tree().get_nodes_in_group("top")[0].global_position
	var bottom = get_tree().get_nodes_in_group("bottom")[0].global_position
	
	if global_position.y <= top.y:
		global_position.y = top.y +1
	if global_position.y >= bottom.y:
		global_position.y = bottom.y -1

func spawnBurbujas():
	var bubble = burbujasAsset.instance()
	get_tree().get_nodes_in_group("Main")[0].add_child(bubble);
	bubble.global_position = global_position;
