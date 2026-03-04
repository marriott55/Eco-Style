extends TouchScreenButton

var clic = preload("res://juegos/minijuego3/musica/efectos/ding.wav")
var speedRotation = 10
var velocity = Vector2.ZERO


func _process(delta):
	rotation += speedRotation * delta
	
func _on_hacha_asset_pressed():
	get_parent().queue_free()
	SonidosEfx.stream = clic
	SonidosEfx.play()
