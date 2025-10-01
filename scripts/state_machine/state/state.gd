extends Node
class_name State


var state_machine:StateMachine

func update(_delta:float) -> void:
	pass

func physics_update(_delta:float) -> void:
	pass

func handless_input(_event:InputEvent) -> void:
	pass

func enter_state(_need:Dictionary = {}) -> void:
	pass

func exit_state() -> void:
	pass
