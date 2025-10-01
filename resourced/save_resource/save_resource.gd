extends Resource
class_name SaveResource


@export var player_position:Vector2
@export var score:float
@export var enemy_position:Array[Vector2]
@export var money_position:Array[Vector2]
@export var map_generation:Array


const SAVE_GAME_PATH = "user://save.tres"

static func has_save() -> bool:
	return ResourceLoader.exists(SAVE_GAME_PATH)



static func load_save() -> SaveResource:
	return ResourceLoader.load(SAVE_GAME_PATH, "", ResourceLoader.CACHE_MODE_IGNORE)


func save_game() -> void:
	ResourceSaver.save(self, SAVE_GAME_PATH)
