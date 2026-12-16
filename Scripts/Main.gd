extends Node2D

var turn : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	turn = 1
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func destroy_node(node: Node2D) -> void:
	node.queue_free()
