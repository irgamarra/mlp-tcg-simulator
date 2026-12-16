extends Node2D

var harmony: int
var power: int
var text: String
var destroy = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_power(randi_range(0, 100))

func set_power(new_power) -> void:
	self.power = new_power
	get_node("Visual/Card Text").set_text(str(self.power))
