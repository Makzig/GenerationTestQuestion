extends State


var move_speed:float = 5000.0
@export var ray_cast:RayCast2D
@onready var timer: Timer = $Timer

var move_vector:Vector2

func _ready() -> void:
	move_speed = Global.config.enemy_move_speed


func enter_state(_need:Dictionary ={}) -> void:
	move_vector = get_random_vector()
	timer.start()
	timer.timeout.connect(func(): 
		state_machine.change_to("Idle"), CONNECT_ONE_SHOT)


func movement() -> void:
	var move_char:CharacterBody2D = owner
	var delta_time:float = get_physics_process_delta_time()
	
	if ray_cast.is_colliding():
		move_vector = get_random_vector()
	
	ray_cast.rotation = move_vector.angle()
	
	move_char.velocity = move_speed * delta_time * move_vector
	move_char.move_and_slide()

func get_random_vector() -> Vector2:
	return Vector2(
		randf_range(-1, 1),
		randf_range(-1, 1)
	)


func physics_update(_delta:float) -> void:
	movement()
