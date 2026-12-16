extends Node2D

var scene_card = preload("res://Scenes/card.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var card_top = scene_card.instantiate()
	var card_bottom = scene_card.instantiate()
	var top = get_node("Top/Left")
	var bottom = get_node("Bottom/Left")
	top.add_child(card_top)
	bottom.add_child(card_bottom)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
