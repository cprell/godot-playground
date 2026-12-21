class_name Player
extends CharacterBody2D

@export var speed: int = 150
@export var interact_area: Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()


func teleport_to(_position: Vector2):
	global_position = _position
	velocity = Vector2.ZERO


# with this we can interact with many different objects, as long as they have implemented interact()
func _unhandled_input(_event: InputEvent):
	if _event.is_action_pressed("interact"):
		for area in interact_area.get_overlapping_areas():
			if area.owner is Sign:
				var text_sign := area.owner as Sign
				if global_position.y > text_sign.global_position.y:
					text_sign.show_front_text()
					return
				else:
					text_sign.show_back_text()
					return

			# currently unused, but very nice for future reference
			if area.owner.has_method("interact"):
				area.owner.interact(self)
				return