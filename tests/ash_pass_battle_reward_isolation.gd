extends SceneTree

const SESSION_SCRIPT = preload("res://scripts/game_session.gd")
const COMBAT_SCRIPT = preload("res://scripts/combat.gd")
const SAVE_PATH := "user://eternal_dusk_save.json"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()

	var session := SESSION_SCRIPT.new()
	root.add_child(session)
	session.story_flags = {"ash_pass_first_encounter_started": true}

	var combat := Control.new()
	combat.set_script(COMBAT_SCRIPT)
	root.add_child(combat)
	await process_frame

	# The Ash Pass scene reuses the Oath-Eater combat presentation, but must
	# not consume the canonical Oath-Eater fixed loot or reward-claim source.
	assert(bool(session.story_flags.get("ash_pass_first_encounter_started", false)), "Ash Pass encounter marker must remain set during victory.")
	var ash_rewards: Dictionary = session.claim_battle_completion_rewards("ash_pass_first_encounter", 180, 90, 5)
	assert(int(ash_rewards.get("xp_each", 0)) == 180, "Ash Pass must claim its own progression reward source.")
	assert(not session.claimed_reward_sources.has("battle:oath_eater_trial"), "Ash Pass must not claim the canonical Oath-Eater reward source.")
	assert(session.claim_fixed_battle_loot("oath_eater_trial").get("items", []).has("keen_ring"), "The canonical Oath-Eater fixed loot must remain available.")

	combat.queue_free()
	session.queue_free()
	await process_frame

	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore != null, "Could not restore original save file.")
		restore.store_buffer(original_save)
		restore.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: Ash Pass prototype reward source is isolated from canonical Oath-Eater loot.")
	quit(0)
