extends Node2D

var harmony: int
var power: int
var text: String
var destroy = false
var moving = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_power(randi_range(0, 100))

func set_power(new_power) -> void:
	self.power = new_power
	get_node("Visual/Power").set_text(str(self.power))

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed('mouseLeft'):
		print("AAAAAAA")
		self.transform2d.position = event.position
		moving = true
	if Input.is_action_just_released('mouseLeft'):
		moving = false
