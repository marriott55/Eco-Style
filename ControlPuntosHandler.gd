extends Node

#******** PANEL DE CONTROL DE LA ESCENA DE RECOGER BASURA EN EL MAR **********
const MAX_PUNTOS_MAR = 100 # Puntos que hay que conseguir en cada nivel 
const MAX_DAMAGE_MAR = 10 # Maximo daño permitido por nivel
const MAX_DAMAGE_ARBOL = 100 #Cantidad de vidas de la arbol
var levelMar = 1  #Control de nivel, hasta ahora se manejan solo 3
var damageMar = 0 #Puntos en contra cuando la basura cae
var puntosMar = 0 #Puntos a favor cuando el personaje captura una basura
var error = preload("res://juegos/minijuego3/musica/efectos/error.wav")
var acierto = preload("res://juegos/minijuego3/musica/efectos/ding.wav")
var vidaArbol = 0

#Incrementa daño al caer una basura al mar
func updateDamageMar(value):
	damageMar += value
	SonidosEfx.stream = error
	SonidosEfx.play()
	yield(SonidosEfx, "finished")
	get_tree().get_nodes_in_group("damage_mar")[0].text = str(damageMar) + "/" + str(MAX_DAMAGE_MAR)
	
#Incrementa puntos al capturar una basura
func updateLiveMar(value):
	puntosMar += value
	SonidosEfx.stream = acierto
	SonidosEfx.play()
	yield(SonidosEfx, "finished")
	get_tree().get_nodes_in_group("puntos_mar")[0].text = str(puntosMar) + "/" + str(MAX_PUNTOS_MAR)

#Actualiza el nivel de complejidad	
func updateLevelMar():
	levelMar += 1

#Actualiza el nivel de vida del arbol
func updateLiveArbol(value):
	vidaArbol += value
	SonidosEfx.stream = error
	SonidosEfx.play()
	#yield(SonidosEfx, "finished")
	get_tree().get_nodes_in_group("vidas_arbol")[0].text = str(vidaArbol)
	get_tree().get_nodes_in_group("progress")[0].value = vidaArbol


