extends Position2D


export (PackedScene) var hacha

		
func spawnAmenaza(obj):
	var amenaza = obj.instance();
	get_tree().get_nodes_in_group("main")[0].add_child(amenaza);
	amenaza.global_position = get_node("Sprite").global_position
	#amenaza.global_position = $Sprite.global_position
func _on_Timer_timeout():
	spawnAmenaza(hacha)
