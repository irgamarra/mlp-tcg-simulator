extends Node2D

var player_deck = [	"bp01-c003","bp01-u002","BP02-U02","SD01A-C002","SD01A-C001","SD01-C001"]
var card_database_reference

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	card_database_reference = preload("res://Scripts/CardDatabase.gd")

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed('mouseLeft'):
		draw_card(1)
		
func draw_card(number_of_cards):
	for n in number_of_cards:
		var card_drawn = player_deck[0]
		player_deck.erase(card_drawn)
		var new_card = $"../..".new_card(card_drawn)
		$"../Hand".add_child(new_card)
		$"../Hand".add_card_to_hand(new_card)
		if player_deck.size() == 0:
			$".".visible = false
			break
