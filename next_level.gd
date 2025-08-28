extends Area2D

const FILE_BEGIN = "res://lvl"

func _on_area_entered(area: Area2D) -> void:
	if(area.is_in_group("Player")):
		var curr_scene_file = get_tree().current_scene.scene_file_path
		var next_lvl_num = curr_scene_file.to_int() + 1
		
		if(curr_scene_file == "res://lvl4.tscn"):
			get_tree().change_scene_to_file.bind("res://tutorial.tscn").call_deferred()
		else:
			var next_lvl_path = FILE_BEGIN + str(next_lvl_num) + ".tscn"
			get_tree().change_scene_to_file.bind(next_lvl_path).call_deferred()
		
		
