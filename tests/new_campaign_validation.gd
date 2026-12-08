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
	session.selected_heroes = ["kael", "lyra", "soren"]
	session.story_flags = {"existing_story_progress": true}
	session.campaign_checkpoint = {
		"checkpoint_id":"existing_checkpoint",
		"region_id":"ash_pass",
		"scene_path":"res://scenes/campaign_world.tscn",
		"world_position":[1.0,2.0,3.0],
		"quest_flags":{"existing_quest":true}
	}

	var original_party: Array[String] = session.selected_heroes.duplicate()
	var original_flags: Dictionary = session.story_flags.duplicate(true)
	var original_checkpoint: Dictionary = session.campaign_checkpoint.duplicate(true)

	assert(not session.start_new_campaign(["kael", "lyra"]), "A party with fewer than three heroes must be rejected.")
	assert(not session.start_new_campaign(["kael", "lyra", "lyra"]), "A party with duplicate heroes must be rejected.")
	assert(not session.start_new_campaign(["kael", "lyra", "eira"]), "A locked hero must be rejected.")

	assert(session.selected_heroes == original_party, "Invalid party must not change the selected party.")
	assert(session.story_flags == original_flags, "Invalid party must not erase story progress.")
	assert(session.campaign_checkpoint == original_checkpoint, "Invalid party must not erase the checkpoint.")

	var valid_party: Array[String] = ["soren", "kael", "lyra"]
	assert(session.start_new_campaign(valid_party), "A valid unlocked trio must start a new campaign.")
	assert(session.selected_heroes == valid_party, "New campaign must save the selected trio.")
	assert(session.story_flags.is_empty(), "New campaign must clear old story flags.")
	assert(session.campaign_checkpoint.is_empty() == false, "Checkpoint should reset to the empty checkpoint structure.")
	assert(String(session.campaign_checkpoint.get("checkpoint_id", "missing")).is_empty(), "New campaign must clear the old checkpoint.")

	var reloaded := SESSION_SCRIPT.new()
	root.add_child(reloaded)
	assert(reloaded.selected_heroes == valid_party, "New campaign party must persist.")
	assert(reloaded.story_flags.is_empty(), "Cleared story flags must persist.")
	assert(String(reloaded.campaign_checkpoint.get("checkpoint_id", "missing")).is_empty(), "Cleared checkpoint must persist.")

	session.queue_free()
	reloaded.queue_free()

	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore != null, "Could not restore original save file.")
		restore.store_buffer(original_save)
		restore.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: invalid new-campaign selections preserve progress; valid selection resets and persists campaign state.")
	quit(0)
