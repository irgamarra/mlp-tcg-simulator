extends Node2D

var harmony: int
var power: int
var text: String
var destroy = false
var moving = false
var original_pos = null
var original_scale = null
var mouse_offset := Vector2.ZERO

func _ready() -> void:
	power = int($Visual/Power.text)

func _process(_delta: float) -> void:
	if moving:
		position = get_global_mouse_position() + mouse_offset
		
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed('mouseLeft'):
		$".".add_child(self)
		mouse_offset = position - get_global_mouse_position()
		moving = true
	if Input.is_action_just_released('mouseLeft'):
		moving = false
		_on_area_2d_mouse_exited()


func _on_area_2d_mouse_entered() -> void:
	if !moving:
		original_pos = $".".position
		original_scale = $".".scale
	
	var tween = get_tree().create_tween()
	var new_position = Vector2($".".position.x,$".".position.y - 280)
	tween.tween_property($".", "position", new_position, 0.1)
	tween.parallel().tween_property($".", "scale", Vector2(1.5,1.5), 0.1)
	tween.parallel().tween_property($".", "z_index", 1, 0)

func _on_area_2d_mouse_exited() -> void:
	if original_pos != null:
		$Area2D.visible = false
		var tween = get_tree().create_tween()
		tween.tween_property($".", "position", original_pos, 0.1)
		tween.parallel().tween_property($".", "scale", Vector2(1,1), 0.1)
		tween.parallel().tween_property($".", "z_index", 0, 0.1)
		tween.chain().tween_property($"Area2D", "visible", true, 0)
