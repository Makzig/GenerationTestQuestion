extends Node2D


@export var block_tiles:TileMapLayer



func _ready() -> void:
	SaveGlobal.saved.connect(_on_save)

func save_game() -> void:
	SaveGlobal.player_position = get_tree().get_first_node_in_group("Player").global_position
	
	SaveGlobal.money_position = []
	for i in get_tree().get_nodes_in_group("Money"):
		SaveGlobal.money_position.append(i.global_position)
	SaveGlobal.enemy_position = []
	for i in get_tree().get_nodes_in_group("Enemy"):
		SaveGlobal.enemy_position.append(i.global_position)
	SaveGlobal.map_generation = block_tiles.get_used_cells()
	SaveGlobal.score = Global.current_money
	SaveGlobal.save_game()
	print_debug("Игра успешно сохранена!")

func _on_save() -> void:
	save_game()
