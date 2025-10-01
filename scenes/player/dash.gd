extends State




@export var dash_speed:float = 1200.0
@export var dash_time:float = 0.75
@export var dash_area:Area2D

@onready var dash_timer:Timer = $Timer


var dash_vector:Vector2 

func enter_state(_need:Dictionary = {}) -> void:
	if !_need.has("dash_vector"):
		state_machine.change_to("Movement")
		return
	dash_vector = _need["dash_vector"]
	dash_timer.timeout.connect(_on_dash_timeout)
	dash_timer.start(dash_time)
	change_collision_mask(false)



func change_collision_mask(enabled:bool) -> void:
	var character:CharacterBody2D = owner
	character.set_collision_mask_value(2, enabled)
	character.set_collision_layer_value(1, enabled)
	dash_area.set_collision_mask_value(2, enabled)

func exit_state() -> void:
	dash_timer.timeout.disconnect(_on_dash_timeout)
	change_collision_mask(true)



func dash() -> void:
	var move_char:CharacterBody2D = owner
	var delta_time:float = get_physics_process_delta_time()
	
	move_char.velocity = dash_speed * delta_time * dash_vector
	
	move_char.move_and_slide()


func physics_update(_delta:float) -> void:
	dash()

func _on_dash_timeout() -> void:
	state_machine.change_to("Movement")
