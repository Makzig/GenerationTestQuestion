extends State

@onready var timer: Timer = $Timer


func _ready() -> void:
	randomize()


func enter_state(_need:Dictionary ={}) -> void:
	timer.start()
	timer.wait_time = randf_range(0.7, 1.5)
	timer.timeout.connect(func(): 
		state_machine.change_to("Walk"), CONNECT_ONE_SHOT)
