extends Node2D

var id: String
var harmony: int
var power: int
var text: String
var destroy = false
var moving = false
var original_pos = null
var original_scale = null
var mouse_offset := Vector2.ZERO
var over_lane = null
const Y_AXIS_HOVER_ON_HAND = 200

func _ready() -> void:
	power = int($Visual/Power.text)

func _process(_delta: float) -> void:
	if moving:
		self.global_position = get_global_mouse_position()
		
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if(get_parent().name == "Hand"):
		if Input.is_action_just_pressed('mouseLeft'):
			scale = Vector2(0.5,0.5)
			moving = true
		if Input.is_action_just_released('mouseLeft'):
			moving = false
			if valid_move():
				get_parent().discard(self)
				original_pos = null
				$Area2D/CollisionShape2D.disabled = true
				self.reparent(over_lane.get_node("CardSlot"))
				self.position = Vector2(0,0)
				self.scale = Vector2(1,1)
			
			_on_area_2d_mouse_exited()

func valid_move():
	if(over_lane == null):
		return false
	if(over_lane.get_node("CardSlot").get_child_count() > 1):
		return false
	return true

func _on_area_2d_mouse_entered() -> void:
	if over_lane != null:
		return
	if moving:
		return
		
	if !moving:
		original_pos = $".".position
		original_scale = $".".scale
	
	var tween = get_tree().create_tween()
	var new_position = Vector2($".".position.x,$".".position.y - Y_AXIS_HOVER_ON_HAND)
	tween.tween_property($".", "position", new_position, 0.1)
	tween.parallel().tween_property($".", "scale", Vector2(1.5,1.5), 0.1)
	tween.parallel().tween_property($".", "z_index", 1, 0)

func _on_area_2d_mouse_exited() -> void:
	if original_pos != null and !moving:
		$Area2D/CollisionShape2D.disabled = true
		var tween = get_tree().create_tween()
		tween.tween_property($".", "position", original_pos, 0.1)
		tween.parallel().tween_property($".", "scale", Vector2(1,1), 0.1)
		tween.parallel().tween_property($".", "z_index", 0, 0.1)
		tween.chain().tween_property($Area2D/CollisionShape2D, "disabled", false, 0)

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_node("..").name in ["Left","Middle","Right"]:
		over_lane = area.get_node("..")

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.get_node("..") == over_lane:
		over_lane = null
