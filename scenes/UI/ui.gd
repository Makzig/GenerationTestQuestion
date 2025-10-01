extends CanvasLayer


@onready var money_label: Label = $MoneyCounter/Label

@onready var lose_menu: Control = $LoseMenu

@onready var win_menu: Control = $WinMenu

@onready var pause: Control = $Pause


func _ready() -> void:
	Global.money_changed.connect(_on_money_changed)
	Global.killed.connect(_on_killed)
	Global.won.connect(_on_won)



func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		pause.visible = true
		get_tree().paused = true


func _on_money_changed() -> void:
	money_label.text = "Монетки: " + str(Global.current_money)


func _on_won() -> void:
	win_menu.visible = true
	SaveGlobal.remove_save()


func _on_killed() -> void:
	lose_menu.visible = true
	SaveGlobal.remove_save()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_reload_button_pressed() -> void:
	get_tree().reload_current_scene()
	Global.current_money = 0
