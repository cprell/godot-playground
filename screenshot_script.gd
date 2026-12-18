extends Node


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS


func _input(_event):
	if _event.is_action_pressed("take_screenshot"):
		if !OS.has_feature("web"):
			take_screenshot()


func take_screenshot():
	await RenderingServer.frame_post_draw
	
	var screenshot: Image = get_viewport().get_texture().get_image()
	# In this case the directory "user://screenshots" translates to C:/Users/username/AppData/Roaming/Godot/app_userdata/godot-playground
	var directory: String = "user://screenshots"
	# Needed for milliseconds, so that I can make sure I don't accidentally overwrite screenshots
	var unix_time = Time.get_unix_time_from_system()
	# Multiply by 1000 to get time in milliseconds, then %1000 to get the last 3 digits.
	var milliseconds = int(unix_time * 1000) % 1000
	# Timestamp returns something like 19:20:20 which is not a valid filename
	var timestamp = Time.get_datetime_string_from_system().replace(":", "_")

	# Path would be something like screenshots/screenshot_2026_12_10T19_25_26_222.png
	var path = "%s/screenshot_%s_%03d.png" % [directory, timestamp, milliseconds]

	var screenshot_success = screenshot.save_png(path)
	if screenshot_success == OK:
		print("Screenshot successfully saved at path %s" % ProjectSettings.globalize_path(path))
	else:
		print("Error while saving screenshot")
