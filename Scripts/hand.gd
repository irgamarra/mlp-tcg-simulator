extends Node2D

var player_hand = []
const CARD_WIDTH = -180

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func add_card_to_hand(card):
	player_hand.insert(0,card)
	update_hand_positions()
	
func update_hand_positions():
	for i in range(player_hand.size()):
		var new_position = calculate_card_position(i)
		var card = player_hand[i]
		card.position = new_position
		#animate_card_to_position(card, new_position)
		
func calculate_card_position(index):
	var total_width = (player_hand.size() -1) * CARD_WIDTH
	var x_offset = (index * CARD_WIDTH) - total_width
	return Vector2(x_offset,0)
	
func animate_card_to_position(card, card_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", card_position, 0.1)

func discard(card):
	print(card)
	player_hand.erase(card)
	update_hand_positions()
