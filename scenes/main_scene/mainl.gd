extends Control

@onready var start_game_button: Button = $VBoxContainer/StartGameButton


func _ready() -> void:
	if SaveResource.has_save():
		start_game_button.text = "Продолжить"
	else:
		start_game_button.text = "Начать"



func _on_start_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/main/precedur_world.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
