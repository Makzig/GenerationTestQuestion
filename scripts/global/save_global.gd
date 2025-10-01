extends Node




var player_position:Vector2
var score:int
var enemy_position:Array[Vector2]
var money_position:Array[Vector2]
var map_generation:Array

## Ресурсы
var save:SaveResource
var config:ConfigResource


signal saved

func _init() -> void:

	if SaveResource.has_save():
		load_save()
	





func save_game() -> void:
	if save == null:
		save = SaveResource.new()
	
	save.player_position = player_position
	save.score = score  
	save.money_position = money_position
	save.map_generation = map_generation
	save.enemy_position = enemy_position
	save.save_game()



func load_save() -> void:
	save = SaveResource.load_save()
	player_position = save.player_position 
	score =  save.score   
	money_position =  save.money_position
	map_generation = save.map_generation
	enemy_position = save.enemy_position 

func remove_save() -> void:
	var dir = DirAccess
	dir.remove_absolute(save.SAVE_GAME_PATH)
	save = null
