extends SceneTree

const SESSION_SCRIPT = preload("res://scripts/game_session.gd")
const SAVE_PATH := "user://eternal_dusk_save.json"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()

	var session := SESSION_SCRIPT.new()
	root.add_child(session)
	var flags := {"ash_pass_waystone_task_started":true,"ash_pass_ancient_inscription_found":false}
	assert(session.set_campaign_checkpoint(
		"ash_pass_entry",
		"ash_pass",
		"res://scenes/campaign_world.tscn",
		Vector3(4.5, 0.0, -12.25),
		flags
	), "A valid campaign checkpoint must be accepted.")

	# The session owns a copy, not a reference to the caller's mutable dictionary.
	flags["ash_pass_waystone_task_started"] = false
	flags["external_mutation"] = true
	var stored := session.get_campaign_checkpoint()
	assert(bool(stored["quest_flags"].get("ash_pass_waystone_task_started", false)), "Checkpoint quest flags must be copied on write.")
	assert(not stored["quest_flags"].has("external_mutation"), "External mutations must not leak into saved checkpoint data.")

	var before_invalid := stored.duplicate(true)
	assert(not session.set_campaign_checkpoint(
		"",
		"ash_pass",
		"res://scenes/campaign_world.tscn",
		Vector3.ZERO,
		{}
	), "An empty checkpoint ID must be rejected.")
	assert(not session.set_campaign_checkpoint(
		"invalid_scene",
		"ash_pass",
		"res://scenes/not_a_real_scene.tscn",
		Vector3.ZERO,
		{}
	), "A missing scene path must be rejected.")
	assert(session.get_campaign_checkpoint() == before_invalid, "Invalid checkpoint updates must not overwrite the existing checkpoint.")

	var reloaded := SESSION_SCRIPT.new()
	root.add_child(reloaded)
	var restored := reloaded.get_campaign_checkpoint()
	assert(String(restored.get("checkpoint_id","")) == "ash_pass_entry", "Checkpoint ID must persist after reload.")
	assert(String(restored.get("region_id","")) == "ash_pass", "Region ID must persist after reload.")
	assert(restored.get("world_position",[]) == [4.5,0.0,-12.25], "World position must persist after reload.")
	assert(bool(restored.get("quest_flags",{}).get("ash_pass_waystone_task_started",false)), "Checkpoint quest flags must persist after reload.")
	assert(not restored.get("quest_flags",{}).has("external_mutation"), "External mutations must not persist.")

	session.queue_free()
	reloaded.queue_free()

	if had_original_save:
		var restore_file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore_file != null, "Could not restore original save.")
		restore_file.store_buffer(original_save)
		restore_file.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: campaign checkpoints validate, isolate quest data, and round-trip through save/load.")
	quit(0)
