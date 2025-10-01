extends State



var move_speed:float = 1200.0

func _ready() -> void:
	move_speed = Global.config.player_move_speed



func movement() -> void:
	var move_char:CharacterBody2D = owner
	var delta_time:float = get_physics_process_delta_time()
	var input_vector:Vector2 = Input.get_vector("move_left","move_right","move_up","move_down")
	
	move_char.velocity = move_speed * delta_time * input_vector
	
	move_char.move_and_slide()

func change_to_dash() -> void:
	var input_vector:Vector2 = Input.get_vector("move_left","move_right","move_up","move_down")
	if Input.is_action_just_pressed("dash"):
		state_machine.change_to("Dash", {dash_vector = input_vector})

func physics_update(_delta:float) -> void:
	movement()
	change_to_dash()
