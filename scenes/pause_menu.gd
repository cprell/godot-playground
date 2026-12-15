extends Control

@export var canvas_layer: CanvasLayer
@export var horizontal_slider: HSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	canvas_layer.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if horizontal_slider.value == 100.0:
		horizontal_slider.value = 0.0
		unpause_game()

# _unhandled_input also possible. is called after _input, but in case of CTRL+O it does not matter.
func _input(_event):
	var scene: Node = get_tree().current_scene
	if scene.is_in_group("no_pause"):
		return

	if Input.is_action_pressed("pause_game"):
		if get_tree().paused == false:
			pause_game()
		else:
			unpause_game()


func pause_game():
	print("Game paused")
	get_tree().paused = true
	canvas_layer.visible = true


func unpause_game():
	print("Game unpaused")
	get_tree().paused = false
	canvas_layer.visible = false
