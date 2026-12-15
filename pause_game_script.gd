extends Node


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS


func _input(_event):
	if Input.is_action_pressed("pause_game"):
		if !OS.has_feature("web"):
			if get_tree().paused == false:
				pause_game()
			else:
				unpause_game()


func pause_game():
	print("Game paused")
	get_tree().paused = true


func unpause_game():
	print("Game unpaused")
	get_tree().paused = false