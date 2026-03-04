extends KinematicBody2D
var gravity = 100
var basura = Vector2()
var random_value = RandomNumberGenerator.new()

var error = preload("res://juegos/minijuego3/musica/efectos/error.wav")
onready var loseScreen = preload("res://juegos/minijuego3/escenas_mar/perdiste.tscn").instance()

func _ready():
	random_value.randomize()
	SonidosEfx.stream = error
	
func _process(delta):
	if ControlPuntosHandler.levelMar == 1:
		gravity = random_value.randi_range(50,120)
	if ControlPuntosHandler.levelMar == 2:
		gravity = random_value.randi_range(100,160)
	if ControlPuntosHandler.levelMar == 3:
		gravity = random_value.randi_range(160,280)
	basura.y += delta * gravity
	var obj = move_and_collide(basura * delta)
	detectarColisiones(obj)
	
func detectarColisiones(obj):
	if obj:
		#Preguntamos si pertenece al grupo
		if obj != null and obj.collider.is_in_group("piso"):
			ControlPuntosHandler.updateDamageMar(1)
			self.queue_free()
			if ControlPuntosHandler.damageMar >= ControlPuntosHandler.MAX_DAMAGE_MAR:
				get_tree().paused = true
				get_tree().get_nodes_in_group("Main")[0].add_child(loseScreen)
				
				
		basura = basura.slide(obj.normal)
