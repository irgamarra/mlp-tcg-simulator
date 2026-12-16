extends Node2D

var turn_node : TextEdit
var attacking_player_node : TextEdit
var contact_phase_node : Node2D
var main_node : Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_node = get_node("/root/Main")
	contact_phase_node= get_node("../ContactPhase")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#TODO:
	#turn_node.text = str(main_node.turn)
	#attacking_player_node.text = str(contact_phase_node.get_attacking_player()) #TODO: Move it to main
	pass
