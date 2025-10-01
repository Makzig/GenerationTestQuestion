extends Control





func _on_resume_pressed() -> void:
	self.visible = false
	get_tree().paused = false


func _on_save_button_pressed() -> void:
	SaveGlobal.saved.emit()


func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_scene/mainl.tscn")
