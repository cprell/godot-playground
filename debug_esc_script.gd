extends Node


func _input(_event):
	if Input.is_action_pressed("ui_cancel"):
		# Disabled for web. configured via Project -> Export -> Features
		if !OS.has_feature("web"):
			get_tree().quit()