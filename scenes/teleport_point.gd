class_name TeleportPoint
extends Area2D

@export_file("*.tscn") var teleport_target_area: String
@export var target_spawn := "Spawn"


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GlobalEvents.area_change.emit(teleport_target_area, target_spawn)
