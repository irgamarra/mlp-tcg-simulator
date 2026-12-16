extends TextEdit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.text_changed.connect(_on_text_changed)

func change_text(new_text) -> void:
	self.text = new_text

#For debugging
func _on_text_changed():
	print(get_node("../../../Card").power)
	get_node("../../../Card").power = int(self.text)
