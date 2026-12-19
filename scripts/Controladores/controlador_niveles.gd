
extends Node

func change_level(scene_path: String) -> void:
	var error := get_tree().change_scene_to_file(scene_path)

	if error != OK:
		push_error("No se pudo cargar la escena: " + scene_path)
