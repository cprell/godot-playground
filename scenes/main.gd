extends Node2D

@export_file("*.tscn") var start_area: String
@export var current_area: Node2D
@export var player: Player
@export var fade: ColorRect

# not sure this is needed. but it makes sure we only try to change area once
var _changing: bool

func _input(_event: InputEvent):
	if Input.is_action_pressed("reset_to_start"):
		reset_game()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalEvents.area_change.connect(_on_area_change)
	initial_load(start_area, "Spawn")


func initial_load(path: String, spawn_name: String):
	var area := load_area(path)
	var spawn := area.get_node_or_null(spawn_name) as Node2D
	player.teleport_to(spawn.position)


func _on_area_change(path: String, spawn_name: String):
	if _changing:
		return
	_changing = true
	call_deferred("change_area", path, spawn_name)


func change_area(path: String, spawn_name: String):
	await fade_tween(1.0, 0.5)
	var area := load_area(path)
	var spawn := area.get_node_or_null(spawn_name) as Node2D
	player.teleport_to(spawn.position)
	await fade_tween(0.0, 0.5)
	_changing = false


func load_area(path: String) -> Node:
	for child in current_area.get_children():
		child.free()
	var area: Node = load(path).instantiate()
	current_area.add_child(area)
	return area


func reset_game():
	call_deferred("change_area", start_area, "Spawn")


func fade_tween(alpha: float, duration: float):
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", alpha, duration)
	await tween.finished
