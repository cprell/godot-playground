class_name Sign
extends StaticBody2D


@export_multiline var text_back: String
@export_multiline var text_front: String
@export var interact_area: Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func show_front_text():
	# print(text_front)
	GlobalEvents.show_text.emit(text_front)


func show_back_text():
	# print(text_back)
	GlobalEvents.show_text.emit(text_back)
