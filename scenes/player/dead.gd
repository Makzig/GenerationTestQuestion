extends State



func _ready() -> void:
	Global.killed.connect(func(): state_machine.change_to("Dead"))
