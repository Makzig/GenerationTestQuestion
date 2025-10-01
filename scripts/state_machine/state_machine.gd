extends Node
class_name StateMachine


@export var current_state:State


signal transited_to(state_name:String)

func _ready() -> void:
	await owner.ready
	
	for child in get_children():
		child.state_machine = self
	current_state.enter_state()

func _process(delta):
	current_state.update(delta)

func _physics_process(delta):
	current_state.physics_update(delta)

func _unhandled_input(event):
	current_state.handless_input(event)

func change_to(state_name:String, state_need:Dictionary = {}):
	if !has_node(state_name):
		printerr("Not state Found")
		return
	transited_to.emit(state_name)
	current_state.exit_state()
	current_state = get_node(state_name)
	current_state.enter_state(state_need)
