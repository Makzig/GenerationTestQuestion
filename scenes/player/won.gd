extends State

@export var detect_area_collision:CollisionShape2D

func _ready() -> void:
	Global.won.connect(func(): state_machine.change_to("Won"))


func enter_state(_need:Dictionary ={}) -> void:
	detect_area_collision.set_deferred("disabled", true)
