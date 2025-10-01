extends Node

var current_money:int = 0:
	set(value):
		current_money = value
		money_changed.emit()
		if current_money == max_money:
			won.emit()

var max_money:int = 15
var max_enemy:int = 3

var config:ConfigResource


func _init() -> void:
	print_debug(ConfigResource.has_config())
	if !ConfigResource.has_config():
		config = ConfigResource.new()
		config.create_config()
	else :
		config = ConfigResource.load_config()
	print_debug(config.money_count)
	max_enemy =  config.enemy_count
	max_money = config.money_count


signal money_changed
signal killed 
signal won
