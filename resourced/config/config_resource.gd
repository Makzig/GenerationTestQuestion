extends Resource
class_name ConfigResource

@export var player_move_speed:float = 5000.0
@export var enemy_move_speed:float = 3000.0
@export var enemy_count:int = 3
@export var money_count:int = 15




func  create_config() -> void:
	ResourceSaver.save(self, OS.get_executable_path().get_base_dir() + "/config.tres")

static  func load_config() -> ConfigResource:
	return ResourceLoader.load(OS.get_executable_path().get_base_dir() + "/config.tres", "", ResourceLoader.CACHE_MODE_IGNORE)

static  func has_config() -> bool:
	return ResourceLoader.exists(OS.get_executable_path().get_base_dir() + "/config.tres")
