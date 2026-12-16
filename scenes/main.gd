extends Node2D

@export var area: Node2D
@export var player: Player
@export var sub_viewport: SubViewport

var _changing: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalEvents.area_change.connect(_on_area_change)
	

func _on_area_change(path: String):
	if _changing:
		return
	_changing = true
	call_deferred("change_area", path)


func change_area(path: String):
	# remove current scene
	# TODO: adjust when current_scene
	# for child_scene in current_area.get_children():
	# 	child_scene.queue_free()
	area.queue_free()

	# load new scene
	# TODO: as of now, it's the same scene
	area = load(path).instantiate()
	# TODO: teleport to a spawnpoint. (create Marker2D, name it, pass the name as argument in this function and search for it in the new instantiated area)
	player.teleport_to(Vector2(400.0, 700.0))

	sub_viewport.add_child(area)
	sub_viewport.move_child(area, 0)
	await get_tree().create_timer(0.3).timeout
	_changing = false
