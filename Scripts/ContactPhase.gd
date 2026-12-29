extends Node2D

var main : Node2D

var players: Array
var active_lane = 0
var adventure_area : Node2D

func _ready():
	#TODO: To not be a button... maybe?
	main = get_node("/root/Main")
	adventure_area = $"../Adventure Area"
	
	var button = Button.new()
	button.text = "Contact Phase"
	button.pressed.connect(_button_pressed)
	add_child(button)
	
	decide_first_player()

func _button_pressed():
	#TODO: get_active_card in each lane
	for n in range(3):
		var lane = get_active_lane(active_lane)
		#TODO: There has to be a better way
		var card_slot = get_attacking_player().get_node(lane+"/CardSlot")
		print(get_attacking_player())
		if(card_slot.get_child_count() == 1):
			var card = card_slot.get_child(0)
			var animation = card.get_node("AnimationPlayer")
			animation.play("Contact")
			determine_winner()
		active_lane = (active_lane + 1) % 3
	main.turn = main.turn + 1

func decide_first_player():
	players = ["Bottom","Top"] #Bottom First
	# players = ["Top","Bottom"] #Top First

func determine_winner() -> void:
	#TODO: get_active_card("Bottom/Top") inside a global script.
	var lane = get_active_lane(active_lane)
	#TODO: Get "card" not by name
	var attacking_card = get_attacking_player().get_node(lane + "/CardSlot").get_child(0)
	var defensive_card = get_defensive_player().get_node(lane + "/CardSlot").get_child(0)
	var card_to_destroy : Node2D
	if(attacking_card == null):
		return
	if(defensive_card == null):
		#TODO: Get defensive player
		hit_defensive_player($"../Player2")
		return
	if(attacking_card.power > defensive_card.power):
		card_to_destroy = defensive_card
	else: if (attacking_card.power != defensive_card.power):
		card_to_destroy = attacking_card
	
	var animation = attacking_card.get_node("AnimationPlayer")
	if(card_to_destroy != null):
		animation.animation_finished.connect(destroy_card.bind(card_to_destroy))
	else:
		animation.animation_finished.connect(destroy_card.bind(attacking_card, defensive_card))
# TODO: get active lane for real, not hardcoded.
func get_active_lane(contact_num:int) -> String:
	var lanes = ["Left","Middle","Right"]
	return lanes[contact_num]

func get_attacking_player() -> Node2D: #TODO: Move it to Main
	var attacking_player = (main.turn - 1) % 2
	return adventure_area.get_node(players[attacking_player]) #Returns Top or Bottom

func get_defensive_player() -> Node2D:
	var defensive_player = main.turn % 2
	return adventure_area.get_node(players[defensive_player])

func destroy_card(anim_name: StringName, card : Node2D, card_two : Node2D = null):
	card.queue_free()
	if(card_two != null):
		card_two.queue_free()


func hit_defensive_player(player):
	player.get_node("Story Area/HP").text = str(int($"../Player2/Story Area/HP".text) - 1)
