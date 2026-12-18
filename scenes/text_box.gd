extends PanelContainer

@export var text_label: Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	GlobalEvents.show_text.connect(open, CONNECT_DEFERRED)


func open(text: String):
	text_label.text = text
	show()
	get_tree().paused = true
	

func _unhandled_input(_event: InputEvent) -> void:
	if visible and _event.is_action_pressed("interact"):
		hide()
		get_tree().paused = false
		get_viewport().set_input_as_handled()
