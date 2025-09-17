extends Control


func _on_jugar_pressed() -> void:
	get_tree().change_scene_to_file("")


func _on_continuar_pressed() -> void:
	pass # Replace with function body.


func _on_salir_pressed() -> void:
	get_tree().quit()
