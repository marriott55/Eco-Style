extends Node2D

var random_value = RandomNumberGenerator.new()
var indice

var retoDiarioArray = ["Utiliza un vaso de agua al lavarte los dientes.",
			"Apaga los focos que no utilices durante el día.",
			"Desconecta los aparatos que no utilices.",
			"Recolecta los desechos orgánicos en un compostero",
			"Revisa si no dejaste alguna llave abierta o goteando.",
			"Intenta regular tu tiempo de baño a 5 minutos."]

func _ready():
	random_value.randomize()
	indice = random_value.randi_range(0,5)
	$descripcion.text = retoDiarioArray[indice]
	print("RANDOM ", indice)

func _on_Aceptar_pressed():
	TransitionLayer.change_scene("res://Escenas/Main.tscn")


func _on_Cancelar_pressed():
	pass
	TransitionLayer.change_scene("res://retosDiarios/RetoDiario.tscn")
