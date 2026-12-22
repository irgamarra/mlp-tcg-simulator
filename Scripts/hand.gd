extends Node2D

var player_hand = []
var screen_center_x
const CARD_WIDTH = 250
var hand_y_position
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_center_x = get_viewport().size.x / 2
	hand_y_position = $".".position.y
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func add_card_to_hand(card):
	player_hand.insert(0,card)
	update_hand_positions()
	
func update_hand_positions():
	for i in range(player_hand.size):
		var new_position = Vector2(calculate_card_position(i), hand_y_position)
		
func calculate_card_position(index):
	var total_width = (player_hand.size() -1) * CARD_WIDTH
	var x_offset = screen_center_x + index * CARD_WIDTH - total_width / 2
