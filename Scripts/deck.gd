extends Node2D

var player_deck = ["",""]
var my_area

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	my_area = $Area2D
	my_area.input_event.connect(_on_input_event)

#TODO:
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int):
	if event is InputEventMouseMotion:
		if Input.is_action_just_pressed('mouseLeft'):
			print('clicked!')
