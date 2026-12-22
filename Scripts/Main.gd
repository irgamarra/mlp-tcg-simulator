extends Node2D

var turn : int

const CARD_SCENE_PATH = "res://Scenes/card.tscn"
var card_database_reference
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	turn = 1
	card_database_reference = preload("res://Scripts/CardDatabase.gd")
	
	var card_top = new_card("BP02-U02")
	var card_bottom = new_card("SD01C-C002")
	
	$"Adventure Area/Top/Left".add_child(card_top)
	$"Adventure Area/Bottom/Left".add_child(card_bottom)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func destroy_node(node: Node2D) -> void:
	node.queue_free()
	
func new_card(card):
	var db_card = card_database_reference.CARDS[card]
	var card_scene = preload(CARD_SCENE_PATH)
	var new_card = card_scene.instantiate()
	var texture = load('res://Sprites/Cards/'+card+'.webp')
	new_card.get_node("Visual").texture = texture
	new_card.get_node("Visual/Harmony").text = str(db_card[0])
	new_card.get_node("Visual/Power").text = str(db_card[1])
	return new_card
