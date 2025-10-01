extends Node2D





@export var noise_texture:NoiseTexture2D

@onready var block: TileMapLayer = $Tiles/Block
@onready var money_count:int = Global.max_money
@export var enemy_count:int = Global.max_enemy

var noise:Noise 
var world_size:Vector2i = Vector2i(20, 20)

var block_range:Vector2 = Vector2(-0.6, -0.5)




const MONEY_SCENE = preload("res://scenes/objects/money/money.tscn")
const ENEMY_SCENE = preload("res://scenes/objects/enemy/enemy.tscn")


func _ready() -> void:
	randomize()
	if SaveGlobal.save == null:
		noise_texture.noise.seed = randi()
		noise = noise_texture.noise
		generate_world()
	else:
		load_world()



func load_world() -> void:
	for block_pos in SaveGlobal.map_generation:
		spawn_block(block_pos)
	for enemy_pos in SaveGlobal.enemy_position:
		add_enemy(enemy_pos)
	for i in SaveGlobal.money_position:
		add_money(i)
	get_tree().get_first_node_in_group("Player").global_position = SaveGlobal.player_position
	Global.current_money = SaveGlobal.score

func generate_world() -> void:
	for x in range(world_size.x):
		for y in range(world_size.y):
			var noise_value:float = noise.get_noise_2d(x, y)
			_spawn_object_value(noise_value, Vector2i(x, y) )


## Спавнить обьект по значению шума
func _spawn_object_value(noise_value , noise_position) -> void:
	## Ставить проходимый блок
	if noise_value > block_range.x and noise_value < block_range.y:
		block.set_cell(Vector2i(noise_position.x,noise_position.y),0 , Vector2i(0, 0))
	else:
		## Спавним монетку
		if money_count > 0:
			add_money(noise_position * 16 + Vector2i(8, 8))
	## Спавним врага
		elif enemy_count > 0:
			add_enemy(Vector2i(noise_position.x * 16 + 8,noise_position.y * 16 + 8))
	
	


func spawn_block(block_position:Vector2i):
	block.set_cell(Vector2i(block_position.x,block_position.y),0 , Vector2i(0, 0))

func add_money(spawn_position:Vector2) -> void:
	var money:Area2D = MONEY_SCENE.instantiate()
	add_child(money)
	money.global_position = spawn_position
	money_count -= 1


func add_enemy(spawn_position:Vector2) -> void:
	var enemy:CharacterBody2D = ENEMY_SCENE.instantiate()
	add_child(enemy)
	enemy.global_position = spawn_position 
	enemy_count -= 1
