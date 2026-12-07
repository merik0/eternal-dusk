extends Area3D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D and body.name == "Player":
		var world := get_parent()
		if world != null and world.has_method("save_checkpoint_at"):
			world.save_checkpoint_at(body.global_position)
