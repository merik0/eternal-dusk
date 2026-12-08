extends SceneTree

const SESSION_SCRIPT = preload("res://scripts/game_session.gd")
const SAVE_PATH := "user://eternal_dusk_save.json"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()

	var legacy_data := {
		"selected_heroes":["kael","lyra","soren"],
		"unlocked_heroes":["kael","lyra","soren"],
		"campaign_checkpoint":{
			"checkpoint_id":"legacy_ash_pass",
			"region_id":"ash_pass",
			"scene_path":"res://scenes/campaign_world.tscn",
			"world_position":[2.0,0.0,-4.0],
			"quest_flags":{
				"ash_pass_waystone_task_started":true,
				"ash_pass_ancient_inscription_found":true,
				"ash_pass_waystone_task_complete":true
			}
		}
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	assert(file != null, "Could not create temporary legacy save.")
	file.store_string(JSON.stringify(legacy_data))
	file.close()

	var restored := SESSION_SCRIPT.new()
	root.add_child(restored)
	assert(bool(restored.story_flags.get("ash_pass_waystone_task_started", false)), "Missing top-level flags must be restored from checkpoint.")
	assert(bool(restored.story_flags.get("ash_pass_ancient_inscription_found", false)), "Inscription progress must be restored.")
	assert(bool(restored.story_flags.get("ash_pass_waystone_task_complete", false)), "Keeper completion must be restored.")
	assert(String(restored.campaign_checkpoint.get("checkpoint_id","")) == "legacy_ash_pass", "Valid checkpoint must remain loaded.")

	# An explicit current story value wins over the older checkpoint copy.
	var current_data := legacy_data.duplicate(true)
	current_data["story_flags"] = {"ash_pass_ancient_inscription_found":false}
	file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	assert(file != null, "Could not create current-format test save.")
	file.store_string(JSON.stringify(current_data))
	file.close()

	var current := SESSION_SCRIPT.new()
	root.add_child(current)
	assert(not bool(current.story_flags.get("ash_pass_ancient_inscription_found", true)), "Explicit current story flag must override checkpoint copy.")
	assert(bool(current.story_flags.get("ash_pass_waystone_task_complete", false)), "Missing flags should still restore from checkpoint.")

	restored.queue_free()
	current.queue_free()

	if had_original_save:
		var restore_file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore_file != null, "Could not restore original save.")
		restore_file.store_buffer(original_save)
		restore_file.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: checkpoint quest flags restore missing story flags without overriding explicit current values.")
	quit(0)
