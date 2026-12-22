extends Node2D

var player_deck = ["b1-c1","b1-c2"]
var card_database_reference
const CARD_SCENE_PATH = "res://Scenes/card.tscn"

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
		new_card(card_drawn)
		if player_deck.size() == 0:
			$".".visible = false
			break

func new_card(card):
	var card_scene = preload(CARD_SCENE_PATH)
	var new_card = card_scene.instantiate()
	var texture = load('res://Sprites/Cards/'+card+'.png')
	new_card.get_node("Visual").texture = texture
	$"../Hand".add_child(new_card)
	$"../Hand".add_card_to_hand(new_card)
