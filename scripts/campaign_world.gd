extends Node3D

@onready var player: CharacterBody3D = $Player
@onready var hint: Label = $CanvasLayer/Hint

const REGION_ID := "ash_pass"

func _ready() -> void:
	_restore_checkpoint()
	if not GameSession.has_campaign_checkpoint():
		_save_checkpoint()
	hint.text = "Kül Geçidi • Kontrol noktasından geçerek ilerlemeni kaydet."

func _restore_checkpoint() -> void:
	var checkpoint := GameSession.get_campaign_checkpoint()
	if String(checkpoint.get("region_id", "")) != REGION_ID:
		return
	var saved_position: Variant = checkpoint.get("world_position", [])
	if saved_position is Array and saved_position.size() == 3:
		player.global_position = Vector3(float(saved_position[0]), float(saved_position[1]), float(saved_position[2]))

func _save_checkpoint() -> void:
	GameSession.set_campaign_checkpoint(
		"ash_pass_entry",
		REGION_ID,
		"res://scenes/campaign_world.tscn",
		player.global_position,
		GameSession.story_flags
	)

func save_checkpoint_at(position: Vector3) -> void:
	player.global_position = position
	_save_checkpoint()
	hint.text = "İlerlemen kaydedildi."
