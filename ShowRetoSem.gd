extends Node2D


var random_value = RandomNumberGenerator.new()
var indice

var retoDiarioArray = ["Recolecta los desechos orgánicos en un compostero y desechar los inorgánicos con el camión de la basura.",
			"Lleva tus propias bolsas al supermercado (de preferencia de tela).",
			"Reutiliza todo lo que puedas las veces que puedas.",
			"Consume frutas y verduras ecológicas.",
			"Consume productos que puedan reutilizarse.",
			"Consume productos que puedan reciclarse."]


func _ready():
	random_value.randomize()
	indice = random_value.randi_range(0,5)
	$descripcion.text = retoDiarioArray[indice]
	print("RANDOM ", indice)

func _on_Aceptar_pressed():
	TransitionLayer.change_scene("res://Escenas/Main.tscn")


func _on_Cancelar_pressed():
	pass
	TransitionLayer.change_scene("res://Escenas/RetoSemanal.tscn")
