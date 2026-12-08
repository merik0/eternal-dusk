extends SceneTree

const COMBAT_SCENE := preload("res://scenes/combat.tscn")
const SAVE_PATH := "user://eternal_dusk_save.json"

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var absolute_save_path := ProjectSettings.globalize_path(SAVE_PATH)
	var had_original_save := FileAccess.file_exists(SAVE_PATH)
	var original_save := FileAccess.get_file_as_bytes(SAVE_PATH) if had_original_save else PackedByteArray()
	var session := root.get_node_or_null("GameSession")
	assert(session != null, "GameSession autoload must be available.")

	var original_flags: Dictionary = session.story_flags.duplicate(true)
	var original_claims: Array = session.claimed_reward_sources.duplicate()
	var original_currencies: Dictionary = session.currencies.duplicate(true)
	var original_progress: Dictionary = session.shared_progress.duplicate(true)
	var original_hero_progress: Dictionary = session.hero_progress.duplicate(true)

	session.story_flags["ash_pass_first_encounter_started"] = true
	session.story_flags.erase("ash_pass_first_encounter_complete")
	session.claimed_reward_sources.erase("battle:ash_pass_first_encounter")
	session.claimed_reward_sources.erase("oath_eater_trial")

	var combat := COMBAT_SCENE.instantiate()
	root.add_child(combat)
	await process_frame
	combat._finish_battle(true)

	assert(bool(session.story_flags.get("ash_pass_first_encounter_complete", false)), "Victory must complete the Ash Pass encounter story flag.")
	assert(session.claimed_reward_sources.has("battle:ash_pass_first_encounter"), "Victory must claim the Ash Pass battle reward exactly once.")
	assert(not session.claimed_reward_sources.has("battle:oath_eater_trial"), "Ash Pass victory must not consume the canonical Oath-Eater battle reward.")
	assert(not session.claimed_reward_sources.has("oath_eater_trial"), "Ash Pass victory must not consume canonical Oath-Eater fixed loot.")
	assert(combat.next_button.text == "KÜL GEÇİDİNE DÖN", "Victory must expose the return-to-Ash-Pass action.")

	combat.queue_free()
	await process_frame
	session.story_flags = original_flags
	session.claimed_reward_sources = original_claims
	session.currencies = original_currencies
	session.shared_progress = original_progress
	session.hero_progress = original_hero_progress

	if had_original_save:
		var restore := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		assert(restore != null, "Could not restore original save file.")
		restore.store_buffer(original_save)
		restore.close()
	else:
		DirAccess.remove_absolute(absolute_save_path)

	print("PASS: actual Ash Pass combat victory completes the quest, grants isolated rewards, and offers a return action.")
	quit(0)
