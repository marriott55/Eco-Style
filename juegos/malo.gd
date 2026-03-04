extends Position2D
export (PackedScene) var bolsa
export (PackedScene) var mzn
export (PackedScene) var botella
export (PackedScene) var lata
export (PackedScene) var pescado

var random_value = RandomNumberGenerator.new()

func _ready():
	random_value.randomize()

func _on_Timer_timeout():
	var number = random_value.randi_range(1,5)	
	if number == 1:
		spawnBasura(bolsa)
	elif number == 2:
		spawnBasura(mzn)
	elif number == 3:
		spawnBasura(botella)
	elif number == 4:
		spawnBasura(lata)
	elif number == 5:
		spawnBasura(pescado)

		
func spawnBasura(obj):
	var basura = obj.instance();
	get_tree().get_nodes_in_group("Main")[0].add_child(basura);
	basura.global_position = $Sprite.global_position
